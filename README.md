# Find a reference beyond the first result

**Botanical illustration** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3506) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#find-a-reference-beyond-the-first-result)

**Why ask for more than one match?** An illustrator needs several reference leaves. Searching with the same drawing you indexed will often return the drawing itself, which gives you nothing new.

Imagine pointing to the reference on a contact sheet. Cover that card and look at the nearest alternatives. The project removes the query code after retrieval.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-find-a-reference-beyond-the-first-result.git
cd example-find-a-reference-beyond-the-first-result
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | shape | season |
| --- | --- | --- |
| A | Round | Spring |
| B | Long | Summer |
| C | Round | Autumn |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.leaves` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, shape
FROM unishop.leaves
ORDER BY id;
```

Read the three shapes. A is the round reference and B is long.

### 2. Answer the question

```sql
SELECT id, season
FROM unishop.leaves
WHERE shape = 'Round'
ORDER BY id;
```

Check the round cards by season. C is another round leaf from autumn. Compare that target with the shortlist after A is removed.

```json
[
  {
    "id": "A",
    "season": "Spring"
  },
  {
    "id": "C",
    "season": "Autumn"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.

## Take it further

Rank every image, remove the starting leaf and inspect two alternatives.

![A](images/A.png) ![B](images/B.png) ![C](images/C.png)

The sample images are original synthetic drawings. The script encodes the three bundled pictures and writes a vector per picture to the practice table. Use only a disposable development database.

Install local inference with `python -m pip install -r model-requirements.txt`. On first use, the project downloads pinned public ONNX weights from Hugging Face. Computation runs locally on the CPU without a model API key. The sample database receives the records and, for image search, the derived vectors. Treat generated language as a draft and compare it to the original source. See the [CLIP model](https://huggingface.co/Xenova/clip-vit-base-patch32) and [FLAN-T5 model](https://huggingface.co/Xenova/flan-t5-small) for model details.

After the connected sample run, leave the environment variables set and run `python explore.py`.

## Try a change

Try requesting just one hit before removing the reference. You can end up with an empty list.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
