from transformers import AutoTokenizer, AutoModelForSequenceClassification
import torch
import re
from pyvi import ViTokenizer

class SentimentAnalyzer:
    def __init__(self):
        self.model_name = "wonrax/phobert-base-vietnamese-sentiment"
        self.tokenizer = AutoTokenizer.from_pretrained(self.model_name)
        self.model = AutoModelForSequenceClassification.from_pretrained(self.model_name)
        self.model.eval()
        self.id2label = {0: "negative", 1: "neutral", 2: "positive"}

    def preprocess(self, text):
        # Chuẩn hoá và tokenize tiếng Việt
        text = re.sub(r'\s+', ' ', text).strip()
        text = ViTokenizer.tokenize(text.lower())
        return text

    def predict(self, text):
        cleaned = self.preprocess(text)
        inputs = self.tokenizer(cleaned, return_tensors="pt", truncation=True, max_length=128, padding=True)
        with torch.no_grad():
            outputs = self.model(**inputs)
            logits = outputs.logits
            probs = torch.softmax(logits, dim=1)
            pred_id = torch.argmax(probs, dim=1).item()
        return {
            "sentiment": self.id2label[pred_id],
            "confidence": round(probs[0][pred_id].item(), 4)
        }