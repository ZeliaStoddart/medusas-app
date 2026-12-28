const express = require('express');
const router = express.Router();

router.get('/', (req, res) => {
  res.render('home', { titulo: 'Inicio - Mundo Medusas' });
});

router.get('/anatomia', (req, res) => {
  res.render('anatomia', { titulo: 'Anatomía de las Medusas' });
});

module.exports = router;