// Represents an item within an order.
public type OrderItem record {|
    string productId;
    string productName;
    int quantity;
    decimal unitPrice;
|};

// Payload required to create a new order.
public type NewOrder record {|
    string customerName;
    OrderItem[] items;
|};

// Represents a stored order.
public type Order record {|
    string id;
    string customerName;
    OrderItem[] items;
    decimal totalAmount;
    string createdAt;
|};
