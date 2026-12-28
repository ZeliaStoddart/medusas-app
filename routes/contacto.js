const express = require('express');
const nodemailer = require('nodemailer');
const router = express.Router();

// Mostrar formulario de contacto
router.get('/', (req, res) => {
  res.render('contacto', { titulo: 'Contacto' });
});

// Recibir formulario y enviar correo
router.post('/', async (req, res) => {
  const { nombre, email, mensaje } = req.body;

  try {
    const transporter = nodemailer.createTransport({
      host: process.env.MAIL_HOST,
      port: Number(process.env.MAIL_PORT) || 2525,
      auth: {
        user: process.env.MAIL_USER,
        pass: process.env.MAIL_PASS,
      },
    });
    
    await transporter.sendMail({
      from: '"Mundo Medusas" <no-reply@medusas.local>',
      to: process.env.MAIL_TO,
      replyTo: email,
      subject: `Consulta de ${nombre}`,
      text: `Nombre: ${nombre}\nCorreo: ${email}\n\nMensaje:\n${mensaje}`,
    });

    res.render('contacto', { titulo: 'Contacto', enviado: true });
  } catch (error) {
    console.error(error);
    res.render('contacto', {
      titulo: 'Contacto',
      error: 'No se pudo enviar el correo. Revisá los datos de .env.',
    });
  }
});

module.exports = router;