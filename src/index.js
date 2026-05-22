const express = require("express");
const mysql = require("mysql2");
require("dotenv").config();

const app = express();
const port = process.env.PORT || 3000;

// Configuração da conexão com o banco de dados (Cofre)
const db = mysql.createConnection({
  host: process.env.DB_HOST,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
});

db.connect((err) => {
  if (err) {
    console.error("Erro ao conectar no banco de dados:", err);
    return;
  }
  console.log("Conectado ao banco de dados com sucesso!");
});

// Rota principal para listar os produtos
app.get("/", (req, res) => {
  db.query("SELECT * FROM produtos", (err, results) => {
    if (err) {
      res.status(500).send("Erro ao buscar produtos");
      return;
    }
    res.json({
      ambiente: "Homologação (Azure VMs)",
      status_conexao: "OK (VM-DB alcançada)",
      produtos: results,
    });
  });
});

app.listen(port, () => {
  console.log(`Rodando na porta ${port}`);
});
