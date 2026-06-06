//create an express server that listens on port 5000 and has a single endpoint /api that returns a json object with a message "Hello World"
const express = require('express');
const app = express();
const port = 5000;
app.get('/api', (req, res) => {
    res.json({ message: 'Hello World' });
});
app.listen(port, () => {
    console.log(`Server is running on port ${port}`);
});