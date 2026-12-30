import os
import psycopg
from flask import Flask, request

app = Flask(__name__)


def get_conn():
    return psycopg.connect(
        host="db",
        dbname=os.environ["POSTGRES_DB"],
        user=os.environ["POSTGRES_USER"],
        password=os.environ["POSTGRES_PASSWORD"],
    )


@app.route("/")
def index():
    with get_conn() as conn:
        rows = conn.execute("SELECT nom, prenom, telephone FROM employes").fetchall()
    lignes = "".join(f"<li>{n} {p} - {t}</li>" for n, p, t in rows)
    return f"""<h1>AdminBank</h1>
<form action="/search">
  <input name="nom" placeholder="Nom de l'employé">
  <button>Rechercher</button>
</form>
<ul>{lignes}</ul>"""


@app.route("/search")
def search():
    nom = request.args.get("nom", "")
    # VULNÉRABLE (volontaire) : le texte de l'utilisateur est collé dans la requête
    query = f"SELECT nom, prenom, telephone FROM employes WHERE nom = '{nom}'"
    with get_conn() as conn:
        rows = conn.execute(query).fetchall()
    lignes = "".join(f"<li>{n} {p} - {t}</li>" for n, p, t in rows)
    return f"<h1>Résultats</h1><ul>{lignes}</ul>"


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)