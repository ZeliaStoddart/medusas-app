const express = require('express');
const router = express.Router();
const pool = require('../db');

// READ: ver todas las especies
router.get('/', async (req, res) => {
  const [especies] = await pool.query('SELECT * FROM especies ORDER BY id ASC');
  res.render('especies/index', { titulo: 'Especies', especies });
});

// CREATE: mostrar formulario
router.get('/nueva', (req, res) => {
  res.render('especies/nueva', { titulo: 'Nueva especie' });
});

// CREATE: guardar en MySQL
router.post('/', async (req, res) => {
  const { nombre_comun, nombre_cientifico, clase, peligrosidad, habitat, descripcion } = req.body;
  await pool.query(
    'INSERT INTO especies (nombre_comun, nombre_cientifico, clase, peligrosidad, habitat, descripcion) VALUES (?, ?, ?, ?, ?, ?)',
    [nombre_comun, nombre_cientifico, clase, peligrosidad, habitat, descripcion]
  );
  res.redirect('/especies');
});

// UPDATE: mostrar formulario con datos actuales
router.get('/:id/editar', async (req, res) => {
  const [rows] = await pool.query('SELECT * FROM especies WHERE id = ?', [req.params.id]);
  res.render('especies/editar', { titulo: 'Editar especie', especie: rows[0] });
});

// UPDATE: guardar cambios
router.post('/:id/editar', async (req, res) => {
  const { nombre_comun, nombre_cientifico, clase, peligrosidad, habitat, descripcion } = req.body;
  await pool.query(
    'UPDATE especies SET nombre_comun=?, nombre_cientifico=?, clase=?, peligrosidad=?, habitat=?, descripcion=? WHERE id=?',
    [nombre_comun, nombre_cientifico, clase, peligrosidad, habitat, descripcion, req.params.id]
  );
  res.redirect('/especies');
});

// DELETE: borrar registro
router.post('/:id/eliminar', async (req, res) => {
  await pool.query('DELETE FROM especies WHERE id = ?', [req.params.id]);
  res.redirect('/especies');
});

module.exports = router;