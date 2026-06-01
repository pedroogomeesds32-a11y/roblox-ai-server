from flask import Flask, request, jsonify
from openai import OpenAI
import os

app = Flask(__name__)
client = OpenAI(api_key=os.environ.get("OPENAI_API_KEY"))

@app.route("/gerar-imagem", methods=["POST"])
def gerar_imagem():
    dados = request.get_json()

    if not dados or "comando" not in dados:
        return jsonify({"erro": "Nenhum comando enviado"}), 400

    comando = dados["comando"]
    personagem = dados.get("personagem", "um personagem do Roblox")

    prompt = (
        f"Um personagem do Roblox de aparência blocuda e colorida, "
        f"com skin chamada '{personagem}', {comando}. "
        f"Estilo cartoon 3D, fundo branco, alta qualidade, iluminação suave."
    )

    try:
        resposta = client.images.generate(
            model="dall-e-3",
            prompt=prompt,
            size="1024x1024",
            quality="standard",
            n=1,
        )

        url_imagem = resposta.data[0].url
        return jsonify({"url": url_imagem, "prompt_usado": prompt})

    except Exception as e:
        return jsonify({"erro": str(e)}), 500


@app.route("/", methods=["GET"])
def health():
    return jsonify({"status": "Servidor rodando!"})


if __name__ == "__main__":
    port = int(os.environ.get("PORT", 5000))
    app.run(host="0.0.0.0", port=port)
