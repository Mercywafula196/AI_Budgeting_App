from flask import Flask, request, jsonify
import openai
import os

app = Flask(__name__)

openai.api_key = os.getenv("OPENAI_API_KEY") or "YOUR_OPENAI_KEY_HERE"

@app.route('/api/suggest', methods=['POST'])
def suggest():
    data = request.get_json()
    income = data.get('income')
    expenses = data.get('expenses')

    prompt = f"""I want to help a family with monthly income ${income} and monthly expenses ${expenses}.
Provide 3 simple budgeting tips in easy-to-understand language."""

    try:
        response = openai.ChatCompletion.create(
            model="gpt-3.5-turbo",
            messages=[{"role": "user", "content": prompt}],
            max_tokens=150
        )
        suggestion = response.choices[0].message['content'].strip()
    except Exception as e:
        suggestion = f"Error: {str(e)}"

    return jsonify({"suggestion": suggestion})

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)
