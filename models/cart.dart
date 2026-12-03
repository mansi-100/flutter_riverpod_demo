class Cart{
  final int id;
  final String name;
  final int quantity;

  Cart({required this.id, required this.name, required this.quantity});

  Cart copyWith({
    int?id,
    String? name,
    int? quantity
  }){
    return Cart(id: id ?? this.id, name: name ?? this.name, quantity: quantity ?? this.quantity);
  }

}
//why we need copy with method?
/*
at the first time we have created instance

Cart cart= Cart(id: 1, name: '22', quantity: 2);
now suppose we need to change val of the same obj (update krvu che) in that case i can update by creating new obj but ena mate again all values pass krvi pdse so
copywith provides us to create new obj by just adding the val which we want to change\
Cart copyWith({int? quantity}) {
  return Cart(
    id: id,
    name: name,
    quantity: quantity ?? this.quantity,
  );
}
* */