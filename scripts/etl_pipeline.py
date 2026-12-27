
from pathlib import Path
import pandas as pd
import logging

PROJECT_DIR = Path(__file__).resolve().parent.parent
RAW_DIR = PROJECT_DIR / "data" / "raw"
PROCESSED_DIR = PROJECT_DIR / "data" / "processed"

PROCESSED_DIR.mkdir(parents=True, exist_ok=True)

logging.basicConfig(
    filename=PROJECT_DIR / "data" / "etl_pipeline.log",
    level=logging.INFO,
    format="%(asctime)s - %(levelname)s - %(message)s"
)

def run_etl():
    csv_files = sorted(RAW_DIR.glob("*.csv"))

    if not csv_files:
        raise FileNotFoundError("No CSV files found in raw folder")

    success = 0

    for file in csv_files:
        try:
            df = pd.read_csv(file)

            original_rows = len(df)

            df.columns = df.columns.str.strip()
            df = df.drop_duplicates()

            for col in df.select_dtypes(include="object").columns:
                df[col] = df[col].str.strip()

            output_file = PROCESSED_DIR / file.name
            df.to_csv(output_file, index=False)

            logging.info(
                "%s processed: %s rows, %s duplicates removed",
                file.name, len(df),
                original_rows - len(df)
            )

            print(f"SUCCESS: {file.name}")
            print(f"Rows: {len(df)}")
            success += 1

        except Exception as error:
            logging.exception("Failed to process %s", file.name)
            print(f"ERROR: {file.name} - {error}")

    print(f"\nETL COMPLETED: {success}/{len(csv_files)} files")

if __name__ == "__main__":
    run_etl()
