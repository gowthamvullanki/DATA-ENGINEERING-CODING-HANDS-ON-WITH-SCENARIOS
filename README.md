# DATA-ENGINEERING-CODING-HANDS-ON-WITH-SCENARIOS
In this repo I am going to solve different type sql, python, pyspark coding question which will be useful to ace data engineering interviews

<img width="1672" height="941" alt="Python Data Engineering Mind Map" src="https://github.com/user-attachments/assets/5a75705d-8576-4719-9a76-81f4c9dc5bb4" 

  1. Working with Files (CSV, JSON, Parquet)
1.1 CSV (Comma Separated Values)

A plain text table. Each line is a row, and commas separate the columns.

order_id,city,amount
1,Pune,500
2,Delhi,750
python
import csv

# Write
with open("orders.csv", "w", newline="") as f:
    writer = csv.DictWriter(f, fieldnames=["order_id", "city", "amount"])
    writer.writeheader()
    writer.writerow({"order_id": 1, "city": "Pune", "amount": 500})

# Read
with open("orders.csv", newline="") as f:
    for row in csv.DictReader(f):
        print(row["city"], float(row["amount"]))
Code	Meaning
with open(...)	Opens the file and closes it automatically, even after an error
"w"	Write mode. It overwrites the file ("a" appends)
newline=""	Prevents blank lines on Windows
DictReader	Gives each row as a dictionary
float(...)	CSV values are always text, so you convert them

Large files: a 10 GB file may not fit in memory, so read it in pieces.

python
import pandas as pd

for chunk in pd.read_csv("big_orders.csv", chunksize=100_000):
    print(chunk["amount"].sum())   # processes 1 lakh rows at a time

Job scenario: a vendor or bank sends a daily CSV. You check the columns, clean it and load it into a warehouse.

1.2 JSON (JavaScript Object Notation)

Stores data as key and value pairs, and can be nested (data inside data). APIs and Kafka messages often use it.

python
import json
import pandas as pd

order = {
    "order_id": 1,
    "customer": {"name": "Asha", "city": "Pune"},
    "items": [{"product": "Pen", "qty": 2}, {"product": "Book", "qty": 1}],
}

with open("order.json", "w") as f:
    json.dump(order, f, indent=2)      # Python -> file

with open("order.json") as f:
    data = json.load(f)                # file -> Python

print(data["customer"]["city"])        # Pune

# Flatten nested JSON into a table: one row per item
df = pd.json_normalize(data, record_path="items",
                       meta=["order_id", ["customer", "city"]])
print(df)
dump / load work with files.
dumps / loads work with strings (the "s" means string).
record_path="items" makes each item its own row.
meta copies the order details onto each of those rows.

Job scenario: an app sends nested order JSON. Analysts want SQL tables, so you flatten it.

1.3 Parquet

A binary, column-based format that is very common in data engineering.

Row storage (CSV):         [1,Pune,500] [2,Delhi,750]
Column storage (Parquet):  [1,2] [Pune,Delhi] [500,750]

If you need only amount, Parquet reads just that column. It also compresses well and remembers data types.

python
import pandas as pd   # needs: pip install pandas pyarrow

df = pd.DataFrame({"order_id": [1, 2], "city": ["Pune", "Delhi"],
                   "amount": [500.0, 750.0]})

df.to_parquet("orders.parquet", index=False)

# Read only the columns you need
print(pd.read_parquet("orders.parquet", columns=["city", "amount"]))

# Partitioning: one folder per city
df.to_parquet("orders_by_city", partition_cols=["city"], index=False)

partition_cols creates folders such as city=Pune/. A query for Pune can then skip all other cities.

Job scenario: raw CSV or JSON lands in cloud storage (such as S3). You convert it to Parquet, usually partitioned by date, so queries run faster and cost less.

Feature	CSV	JSON	Parquet
Human readable	Yes	Yes	No
Nested data	No	Yes	Yes
Keeps data types	No	Partly	Yes
Best for	Simple exchange	APIs, events	Analytics, big data
2. Connecting to DB, Kafka and API
2.1 Database

The steps are: connect → run query → commit → close. This example uses PostgreSQL (pip install psycopg2-binary) and assumes an orders table where order_id is the primary key.

python
import os
import psycopg2

conn = psycopg2.connect(
    host="localhost", dbname="shop", user="etl_user",
    password=os.environ["DB_PASSWORD"],
)
try:
    with conn:                          # commit on success, rollback on error
        with conn.cursor() as cur:
            cur.execute(
                """INSERT INTO orders (order_id, city, amount)
                   VALUES (%s, %s, %s)
                   ON CONFLICT (order_id)
                   DO UPDATE SET amount = EXCLUDED.amount""",
                (1, "Pune", 500),
            )
            cur.execute("SELECT city, SUM(amount) FROM orders GROUP BY city")
            print(cur.fetchall())
finally:
    conn.close()
os.environ["DB_PASSWORD"]: never write passwords inside code.
cursor: the object that runs your SQL.
%s: safe placeholders. Building SQL by joining strings allows SQL injection.
ON CONFLICT: if the order already exists, update it. This is called an upsert.
commit saves the changes. rollback undoes them.

Job scenario: your nightly job fails halfway and you run it again. With upsert there are no duplicate rows. This property is called idempotency, and interviewers often ask about it.

2.2 Kafka

Kafka is a message pipeline for real-time data.

Producer (app) ──> Topic "orders" ──> Consumer (your pipeline)
Producer sends messages.
Topic is a named channel.
Partition is a slice of a topic, used for parallel work.
Consumer reads messages.
Offset is the position of a message in a partition, like a bookmark.

You need a running Kafka server and pip install confluent-kafka.

Producer:

python
import json
from confluent_kafka import Producer

producer = Producer({"bootstrap.servers": "localhost:9092"})

def report(err, msg):
    if err:
        print("Delivery failed:", err)
    else:
        print("Sent to partition", msg.partition(), "offset", msg.offset())

order = {"order_id": 1, "amount": 500}
producer.produce("orders", key="1", value=json.dumps(order), callback=report)
producer.flush()   # wait until messages are delivered

Consumer:

python
import json
from confluent_kafka import Consumer

consumer = Consumer({
    "bootstrap.servers": "localhost:9092",
    "group.id": "order-loader",
    "auto.offset.reset": "earliest",
    "enable.auto.commit": False,
})
consumer.subscribe(["orders"])

try:
    while True:
        msg = consumer.poll(1.0)        # wait up to 1 second
        if msg is None:
            continue
        if msg.error():
            print(msg.error())
            continue
        order = json.loads(msg.value())
        print("Processing", order)      # save to DB here
        consumer.commit(message=msg)    # bookmark only after success
finally:
    consumer.close()
group.id: consumers with the same ID share the work.
earliest: a new group starts from the oldest available message.
Committing after processing means a crash does not lose the message. It may be read twice, so your database write should be an upsert.

Job scenario: food delivery tracking or fraud detection, where data must be processed within seconds.

2.3 API

An API lets your code ask another system for data over the web. The URL below is a placeholder.

python
import os
import requests

url = "https://api.example.com/orders"
headers = {"Authorization": f"Bearer {os.environ['API_TOKEN']}"}
all_orders, page = [], 1

while True:
    response = requests.get(url, headers=headers,
                            params={"page": page}, timeout=10)
    response.raise_for_status()        # error on 4xx or 5xx
    data = response.json()
    if not data:                       # empty page means finished
        break
    all_orders.extend(data)
    page += 1
headers: carries your login token.
timeout=10: without it, your job can hang for a very long time.
Pagination: APIs send data page by page.
Status codes: 200 OK, 401 bad login, 404 not found, 429 too many requests, 500 server error.

Job scenario: pulling yesterday's payments from a payment gateway every morning.

3. Error Handling (try / except)

In real jobs, files go missing, networks drop and data is wrong. Error handling decides what happens then.

python
try:
    f = open("orders.csv")
except FileNotFoundError:
    print("File has not arrived yet")
else:
    print(f.read())          # runs only if there was NO error
    f.close()
finally:
    print("Check finished")  # ALWAYS runs
Retry for temporary errors
python
import time
import requests

def fetch_with_retry(url, attempts=3):
    for attempt in range(1, attempts + 1):
        try:
            r = requests.get(url, timeout=10)
            r.raise_for_status()
            return r.json()
        except (requests.ConnectionError, requests.Timeout) as e:
            print(f"Attempt {attempt} failed: {e}")
            if attempt == attempts:
                raise                  # give up and report the failure
            time.sleep(2 ** attempt)   # wait 2s, then 4s

This waiting pattern is called exponential backoff. A wrong password should not be retried, but a network drop should. In a real job you would also retry 429 and 5xx responses.

Bad records should not stop the whole job
python
rows = [{"amount": "500"}, {"amount": "abc"}, {"amount": "900"}]
good, bad = [], []

for row in rows:
    try:
        good.append(float(row["amount"]))
    except (ValueError, KeyError) as e:
        bad.append({"row": row, "error": str(e)})

print(good)   # [500.0, 900.0]
print(bad)    # the "abc" row with its reason

Job scenario: 5 rows out of 10 lakh are corrupt. You load the good ones and save the bad ones separately for checking. That place is called a Dead Letter Queue (DLQ).

Avoid this, because it hides failures:

python
try:
    load_data()
except:
    pass
4. Logging

A log is your program's diary. If a job fails at 2 AM, the log tells you what happened.

Why not print()? Logging adds the time and severity level, can write to files, and lets you filter messages.

Level	Use	Example
DEBUG	Developer details	"Query took these parameters"
INFO	Normal progress	"Loaded 5000 rows"
WARNING	Odd, but job continues	"3 bad rows skipped"
ERROR	A step failed	"DB insert failed"
CRITICAL	Whole system in trouble	"Database unreachable"
python
import logging

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s | %(levelname)s | %(name)s | %(message)s",
    handlers=[logging.FileHandler("pipeline.log"), logging.StreamHandler()],
)
log = logging.getLogger("orders_pipeline")

log.info("Job started")
log.warning("Skipped %d bad rows", 3)

try:
    10 / 0
except ZeroDivisionError:
    log.exception("Calculation failed")   # also saves the full traceback
level=INFO: shows INFO and above, and hides DEBUG.
FileHandler writes to a file. StreamHandler writes to the screen.
Never log passwords, tokens or customer personal data.
5. All Topics Together: Mini Project

Run this one on your computer (pip install pandas pyarrow). It uses SQLite, so you need no database server. I tested it.

python
import csv, logging, sqlite3
import pandas as pd

logging.basicConfig(level=logging.INFO,
    format="%(asctime)s | %(levelname)s | %(message)s",
    handlers=[logging.StreamHandler(), logging.FileHandler("pipeline.log")])
log = logging.getLogger("orders_pipeline")

def make_sample_file():
    with open("orders.csv", "w", newline="") as f:
        f.write("order_id,city,amount\n1,Pune,500\n2,Delhi,abc\n3,Mumbai,900\n")

def extract(path):
    with open(path, newline="") as f:
        return list(csv.DictReader(f))

def transform(rows):
    good, bad = [], []
    for row in rows:
        try:
            good.append({"order_id": int(row["order_id"]),
                         "city": row["city"],
                         "amount": float(row["amount"])})
        except (ValueError, KeyError) as e:
            log.warning("Bad row %s | reason: %s", row, e)
            bad.append(row)
    return good, bad

def load(good):
    pd.DataFrame(good).to_parquet("orders.parquet", index=False)
    conn = sqlite3.connect("shop.db")
    try:
        with conn:
            conn.execute("CREATE TABLE IF NOT EXISTS orders "
                         "(order_id INTEGER PRIMARY KEY, city TEXT, amount REAL)")
            conn.executemany(
                "INSERT INTO orders VALUES (:order_id, :city, :amount) "
                "ON CONFLICT(order_id) DO UPDATE SET "
                "city=excluded.city, amount=excluded.amount", good)
    finally:
        conn.close()

def main():
    log.info("Pipeline started")
    try:
        make_sample_file()
        rows = extract("orders.csv")
        good, bad = transform(rows)
        load(good)
        log.info("Done | read=%d loaded=%d rejected=%d",
                 len(rows), len(good), len(bad))
    except Exception:
        log.exception("Pipeline failed")
        raise

if __name__ == "__main__":
    main()

How it flows (this is called ETL):

Extract: read the CSV.
Transform: convert data types and separate bad rows.
Load: save to Parquet and the database.

Result: 3 rows read, 2 loaded, 1 rejected (abc). Run it twice and the database still has only 2 rows, because of the upsert.
