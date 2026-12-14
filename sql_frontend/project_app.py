"""ITM 220: starter for a small personal-project Streamlit app.

Students change only the YOUR PROJECT SETTINGS section using SQL that already
works in MySQL. The app asks for local connection information; it stores no
password in this file.
"""

import mysql.connector
import streamlit as st

# ============================================================================
# YOUR PROJECT SETTINGS — change only this section. The Guided Project App
# Builder creates this block from SQL that you have already tested:
# https://byui-cse.github.io/itm220-course/portfolio-project/streamlit/guided-builder.html
# ============================================================================
APP_TITLE = "DnD Workout System"
APP_DESCRIPTION = "A workout system based around Dungeons and Dragons for nerds who want to have fun while getting in shape."

INPUT_FIELDS = [
    {
        "column": "class_name",
        "label": "the name of the class"
    }
]

INSERT_SQL = """INSERT INTO class (class_name) VALUES (%s);"""

LIST_SQL = """SELECT 
    c.class_name,
    AVG(ch.current_level_id) AS average_level
FROM class c
LEFT JOIN `character` ch
    ON c.class_id = ch.class_id
GROUP BY c.class_id, c.class_name
ORDER BY c.class_name;"""

FILTER_LABEL = "find a character"
FILTER_MODE = "contains"
FILTER_SQL = """SELECT ch.character_name,
    cl.class_name,
    ch.current_level_id
FROM `character` ch
JOIN class cl
    ON ch.class_id = cl.class_id
WHERE ch.character_name LIKE %s
ORDER BY ch.character_name;"""
# ============================================================================
# Supplied app structure — do not change below this line without targeted help.
# ============================================================================
st.set_page_config(page_title=APP_TITLE, layout="centered")
st.title(APP_TITLE)
st.caption(APP_DESCRIPTION)

with st.sidebar:
    st.header("Connection")
    host = st.text_input("Host", "127.0.0.1")
    port = st.number_input("Port", 1, 65535, 3306)
    user = st.text_input("MySQL username", "root")
    password = st.text_input("MySQL password", type="password")
    st.caption("Use the password from your MySQL installation. If you do not remember it, review the MySQL installation assignments and the course's suggested password.")
    database_name = st.text_input("Project database name")


def connect():
    return mysql.connector.connect(
        host=host, port=int(port), user=user, password=password, database=database_name
    )


def select_rows(sql, parameters=()):
    connection = connect()
    cursor = connection.cursor(dictionary=True)
    cursor.execute(sql, parameters)
    rows = cursor.fetchall()
    cursor.close()
    connection.close()
    return rows


def change_data(sql, parameters=()):
    connection = connect()
    cursor = connection.cursor()
    cursor.execute(sql, parameters)
    connection.commit()
    cursor.close()
    connection.close()


if not database_name.strip():
    st.info("Enter your project database name in the Connection panel to begin.")
    st.stop()

if "REPLACE_WITH" in INSERT_SQL + LIST_SQL + FILTER_SQL:
    st.warning("Complete the YOUR PROJECT SETTINGS section before running the app.")
    st.stop()

st.subheader("Add a new class")
st.write("Enter the name of the new class, then use the button once to add one row.")
with st.form("insert_form"):
    values = [
        st.text_input(field["label"], key=f"field_{field['column']}")
        for field in INPUT_FIELDS
    ]
    insert_record = st.form_submit_button("Add class")

if insert_record:
    if any(not value.strip() for value in values):
        st.warning("Complete every input box before adding the record.")
    else:
        try:
            change_data(INSERT_SQL, tuple(value.strip() for value in values))
            st.success("The record was added. Check the list below to confirm it.")
        except mysql.connector.Error as error:
            st.error(f"The record was not added: {error}")

st.subheader("Current data")
if st.button("Show current results"):
    try:
        rows = select_rows(LIST_SQL)
        if rows:
            st.dataframe(rows, use_container_width=True, hide_index=True)
        else:
            st.info("The list query returned no rows.")
    except mysql.connector.Error as error:
        st.error(f"Could not load the list: {error}")

st.subheader("Find your Character")
search_value = st.text_input(FILTER_LABEL)
if st.button("Run search"):
    try:
        parameter = f"%{search_value.strip()}%" if FILTER_MODE == "contains" else search_value.strip()
        rows = select_rows(FILTER_SQL, (parameter,))
        if rows:
            st.dataframe(rows, use_container_width=True, hide_index=True)
            st.success(f"Returned {len(rows)} row(s).")
        else:
            st.info("The query returned no rows.")
    except mysql.connector.Error as error:
        st.error(f"Could not run the query: {error}")

st.caption("A small working app is enough. Focus on the person, the database action, and the useful result.")
