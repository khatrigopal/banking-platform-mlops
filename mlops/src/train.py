import argparse
import os
import joblib
import pandas as pd

from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestClassifier
from sklearn.metrics import accuracy_score

parser = argparse.ArgumentParser()

parser.add_argument("--input_data", type=str)
parser.add_argument("--output_dir", type=str)

args = parser.parse_args()

input_file = os.path.join(
    args.input_data,
    "banking_transactions_v1.csv"
)

print(f"Reading dataset from: {input_file}")

df = pd.read_csv(input_file)

df = pd.get_dummies(df)

target = "fraud_label"

X = df.drop(target, axis=1)
y = df[target]

X_train, X_test, y_train, y_test = train_test_split(
    X,
    y,
    test_size=0.2,
    random_state=42
)

model = RandomForestClassifier(
    n_estimators=100,
    random_state=42
)

model.fit(X_train, y_train)

predictions = model.predict(X_test)

accuracy = accuracy_score(y_test, predictions)

print(f"Accuracy = {accuracy}")

os.makedirs(args.output_dir, exist_ok=True)

model_path = os.path.join(
    args.output_dir,
    "fraud_model.pkl"
)

joblib.dump(model, model_path)

print(f"Model saved to: {model_path}")