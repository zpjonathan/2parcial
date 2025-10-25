const express = require('express');
const app = express();
const port = 3000;

app.get('/', (req, res) => {
  res.json({
    nombre: "ovidio jonathan zacapa patriz",
    expediente: "25894",
    codigo_estudiantil: "zp22-I04-001"
  });
});

app.get('/health', (req, res) => {
  res.json({ status: "OK" });
});

app.listen(port, () => {
  console.log(`Servidor corriendo en http://localhost:${port}`);
});
