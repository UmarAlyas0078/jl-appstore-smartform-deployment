var express = require('express');
var path = require('path');
var createError = require('http-errors');
var logger = require('morgan');

var app = express();

// Set up middleware
app.use(logger('dev'));
app.use(express.json());
app.use(express.urlencoded({ extended: false }));

// Serve static files from the 'build/web' directory
app.use(express.static(path.join(__dirname, 'build/web')));

// Handle all other routes by serving the index.html file
app.get('*', function(req, res) {
  res.sendFile(path.join(__dirname, 'build/web', 'index.html'));
});

// Catch 404 and forward to error handler
app.use(function(req, res, next) {
  next(createError(404));
});

// Error handler
app.use(function(err, req, res, next) {
  res.locals.message = err.message;
  res.locals.error = req.app.get('env') === 'development' ? err : {};

  res.status(err.status || 500);
  res.send('Error: ' + err.message); // Simple error response; adjust as needed
});

module.exports = app;
