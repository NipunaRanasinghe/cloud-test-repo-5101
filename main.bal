import ballerina/http;
import ballerina/uuid;
import ballerina/time;

// In-memory store for orders, keyed by order id.
isolated map<Order> orders = {};

service /orders on new http:Listener(9090) {

    // Creates a new order.
    resource function post .(@http:Payload NewOrder newOrder) returns Order|http:BadRequest {
        if newOrder.items.length() == 0 {
            return <http:BadRequest>{
                body: {message: "An order must contain at least one item."}
            };
        }

        decimal totalAmount = 0d;
        foreach OrderItem item in newOrder.items {
            totalAmount += item.unitPrice * <decimal>item.quantity;
        }

        string orderId = uuid:createType1AsString();
        string createdAt = time:utcToString(time:utcNow());

        Order newOrderRecord = {
            id: orderId,
            customerName: newOrder.customerName,
            items: newOrder.items,
            totalAmount: totalAmount,
            createdAt: createdAt
        };

        lock {
            orders[orderId] = newOrderRecord.clone();
        }

        return newOrderRecord;
    }

    // Lists all orders.
    resource function get .() returns Order[] {
        lock {
            return orders.toArray().clone();
        }
    }
}
