from pathlib import Path
import duckdb
import streamlit as st
import pandas as pd
import numpy as np

#โค้ดจากเอไอ
st.markdown(
    """
    <h1 style="
        background: linear-gradient(90deg, #7c3aed, #2563eb, #06b6d4);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        text-shadow: 0 2px 10px rgba(37, 99, 235, 0.18);
    ">
        Hello World: This it my first streamlit app: Mr.Sitthinon Chueakuna ID 683020261-4
    </h1>
    """,
    unsafe_allow_html=True,
)


st.set_page_config(page_title="คลังข้อมูล Northwind", layout="wide")

st.title("คลังข้อมูล Northwind")

tab1, tab2, tab3 = st.tabs(
    ["1. ตารางในคลัง", "2. ดูข้อมูลในตาราง", "3. สรุปยอดขาย"]
)

# ใช้ไฟล์ฐานข้อมูลเดิมจากโค้ดก่อนหน้า
database_path = Path(__file__).resolve().parent / "northwind_db.duckdb"
if not database_path.exists():
    st.error(f"ไม่พบไฟล์ฐานข้อมูล {database_path.name}")
    st.stop()


def normalize_schema(schema_name: str) -> str | None:
    if schema_name == "raw" or schema_name.endswith("_raw"):
        return "raw"
    if schema_name == "staging" or schema_name.endswith("_staging"):
        return "staging"
    if schema_name == "warehouse" or schema_name.endswith("_warehouse"):
        return "warehouse"
    return None


def quote_ident(identifier: str) -> str:
    return '"' + identifier.replace('"', '""') + '"'


def load_catalog_summary(db_path: Path) -> pd.DataFrame:
    connection = duckdb.connect(str(db_path), read_only=True)
    try:
        objects_df = connection.execute(
            """
            SELECT
                table_schema,
                table_name,
                table_type
            FROM information_schema.tables
            WHERE table_type IN ('BASE TABLE', 'VIEW')
              AND table_schema NOT IN ('information_schema', 'pg_catalog')
            ORDER BY table_schema, table_name
            """
        ).fetchdf()

        columns_count_df = connection.execute(
            """
            SELECT
                table_schema,
                table_name,
                COUNT(*) AS columns
            FROM information_schema.columns
            GROUP BY table_schema, table_name
            """
        ).fetchdf()

        merged_df = objects_df.merge(
            columns_count_df,
            on=["table_schema", "table_name"],
            how="left",
        )
        merged_df["columns"] = merged_df["columns"].fillna(0).astype(int)
        merged_df["layer"] = merged_df["table_schema"].apply(normalize_schema)
        merged_df = merged_df.dropna(subset=["layer"]).copy()

        # จัดลำดับชั้นข้อมูลให้เป็น raw -> staging -> warehouse ตามภาพตัวอย่าง
        layer_order = {"raw": 0, "staging": 1, "warehouse": 2}
        merged_df["layer_rank"] = merged_df["layer"].map(layer_order)
        merged_df = merged_df.sort_values(
            by=["layer_rank", "table_name"],
            ascending=[True, True],
        ).reset_index(drop=True)

        row_counts: list[int] = []
        for _, row in merged_df.iterrows():
            full_name = (
                f"{quote_ident(row['table_schema'])}."
                f"{quote_ident(row['table_name'])}"
            )
            count_val = connection.execute(
                f"SELECT COUNT(*) FROM {full_name}"
            ).fetchone()[0]
            row_counts.append(int(count_val))

        result_df = pd.DataFrame(
            {
                "schema": merged_df["layer"],
                "table": merged_df["table_name"],
                "type": merged_df["table_type"],
                "rows": row_counts,
                "columns": merged_df["columns"],
            }
        )
        return result_df
    finally:
        connection.close()


try:
    catalog_df = load_catalog_summary(database_path)
except duckdb.Error as error:
    st.error(f"อ่านข้อมูลตารางจากฐานข้อมูลไม่สำเร็จ: {error}")
    st.stop()

with tab1:
    st.subheader("ตารางในคลังข้อมูล")

    metric_cols = st.columns(3)
    for col, layer in zip(metric_cols, ("raw", "staging", "warehouse")):
        count_in_layer = int((catalog_df["schema"] == layer).sum())
        with col:
            st.metric(f"schema {layer}", f"{count_in_layer} ตาราง")

    st.dataframe(catalog_df, hide_index=True, use_container_width=True)

with tab2:
    st.subheader("ดูข้อมูลในตาราง")
    if catalog_df.empty:
        st.info("ยังไม่มีตารางให้เลือกดู")
    else:
        options = [
            f"{row['schema']}.{row['table']}"
            for _, row in catalog_df.iterrows()
        ]
        selected = st.selectbox("เลือกตาราง", options)
        selected_schema, selected_table = selected.split(".", 1)

        connection = duckdb.connect(str(database_path), read_only=True)
        try:
            preview_df = connection.execute(
                f"SELECT * FROM {quote_ident(selected_schema)}.{quote_ident(selected_table)} LIMIT 100"
            ).fetchdf()
        finally:
            connection.close()

        st.dataframe(preview_df, hide_index=True, use_container_width=True)

with tab3:
    st.subheader("สรุปยอดขาย")
    st.info("สามารถเพิ่มคิวรีสรุปยอดขายจากชั้น warehouse ได้ในแท็บนี้ครับ")