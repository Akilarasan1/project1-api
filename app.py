from fastapi import FastAPI

app = FastAPI()


@app.get("/")
def health():
    return {"status": "updated through CI/CD"}

@app.get("/analyze")
def analyze(text: str = "hello docker world"):
    words = text.split()
    return {"word_count": len(words), "char_count": len(text)}