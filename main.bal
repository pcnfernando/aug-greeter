import ballerina/http;

listener http:Listener greeterListener = new (9090);

service /greeter on greeterListener {

    resource function get greeting(string name = "World") returns string {
        return string `Hello, ${name}!`;
    }
}
