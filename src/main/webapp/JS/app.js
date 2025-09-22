// app.js per usare Angular per le view, ma non viene usata perchè si preferisce usare Angular solo
//per la dinamicità delle pagine.
//si continuano ad usare le jsp.

var app = angular.module('app', ['ngRoute','ngResource']);

app.config(['$routeProvider', function($routeProvider) {
    $routeProvider
        .when('/', {
            templateUrl: 'resources/static/views/homepage.html',
            controller: 'HomeController'
        })
        .otherwise({
            redirectTo: '/'
        });
}]);
