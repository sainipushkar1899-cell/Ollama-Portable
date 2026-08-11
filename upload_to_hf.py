from huggingface_hub import HfApi, create_repo

token = "YOUR_HF_TOKEN" # Replace with your actual Hugging Face token
username = "Saini-Deve99"
repo_id = f"{username}/Ollama-Portable-Models"

api = HfApi()

try:
    create_repo(repo_id=repo_id, token=token, repo_type="dataset", exist_ok=True)
    print(f"Repo {repo_id} created or already exists.")
except Exception as e:
    print(f"Error creating repo: {e}")

try:
    api.upload_folder(
        folder_path="./models",
        repo_id=repo_id,
        repo_type="dataset",
        token=token,
    )
    print(f"Successfully uploaded models folder to {repo_id}")
except Exception as e:
    print(f"Error uploading folder: {e}")
