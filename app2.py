from pathlib import Path

import duckdb
import streamlit as st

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

st.subheader("ตารางในคลังข้อมูล แบ่งตามชั้นข้อมูล")

database_path = Path(__file__).resolve().parent / "northwind_db.duckdb"
if not database_path.exists():
    st.error(f"ไม่พบไฟล์ฐานข้อมูล {database_path.name}")
    st.stop()

try:
    connection = duckdb.connect(str(database_path), read_only=True)
    try:
        tables = connection.execute(
            """
            SELECT
                CASE
                    WHEN table_schema = 'raw' THEN 'raw'
                    WHEN table_schema = 'staging'
                      OR regexp_matches(table_schema, '(^|_)staging$') THEN 'staging'
                    WHEN table_schema = 'warehouse'
                      OR regexp_matches(table_schema, '(^|_)warehouse$') THEN 'warehouse'
                END AS layer,
                table_name
            FROM information_schema.tables
            WHERE table_type IN ('BASE TABLE', 'VIEW')
              AND table_schema NOT IN ('information_schema', 'pg_catalog')
              AND (
                    table_schema = 'raw'
                    OR regexp_matches(table_schema, '(^|_)staging$')
                    OR regexp_matches(table_schema, '(^|_)warehouse$')
              )
            ORDER BY layer, table_name
            """
        ).fetchdf()
    finally:
        connection.close()
except duckdb.Error as error:
    st.error(f"อ่านรายชื่อตารางจากฐานข้อมูลไม่สำเร็จ: {error}")
    st.stop()

layer_columns = st.columns(3)
for column, layer in zip(layer_columns, ("raw", "staging", "warehouse")):
    layer_tables = tables.loc[tables["layer"] == layer, ["table_name"]]
    with column:
        st.metric(f"{layer} — จำนวนตาราง", len(layer_tables))
        if layer_tables.empty:
            st.caption("ยังไม่มีตาราง")
        else:
            st.dataframe(layer_tables, hide_index=True, width="stretch")