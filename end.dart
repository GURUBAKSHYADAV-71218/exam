/*
===========================================================
Dart Programming Coding Assignment
Course: Web Technology(CS208B)

Instructions:
1. DO NOT change function names
2. DO NOT modify the driver() function
3. Implement logic only inside the marked sections
4. Use Dart concepts wherever required
===========================================================
*/


// ------------------ Dummy Data ------------------

List<int?> nums = [-3,12,null,5,-2,20,16,null,8];

class Customer {
  String name;
  int id;
  int age;
  String category;
  String city;

  Customer(this.name,this.id,this.age,this.category,this.city);
}

Customer cust = Customer("Rahul",101,25,"Premium","Delhi");



// =================================================
// Q1
// Demonstrate Dart Null Safety.
//
// Given a list of nullable integers.
// If an element is null → add 1 to the sum.
// Otherwise add the square of the number.
//
// Example:
// [2, null, 3] → 2² + 1 + 3² = 4 + 1 + 9 = 14
// =================================================
int safeSquareSum(List<int?> arr){

  int sum = 0;

  for (var num in arr) {
    if (num == null) {
      sum += 1;
    } else {
      sum += num * num;
    }
  }

  return sum;
}



// =================================================
// Q2
// Using loop and condition with null safety,
// return the sum of all EVEN numbers.
//
// Rules:
// - Ignore null values
// - If number is even → add it to sum
// - If number is odd → subtract it from sum
//
// Example:
// [4, null, 5, 6]
// → 4 + (-5) + 6 = 5
// =================================================
int sumEven(List<int?> arr){

  int sum = 0;

  for (var num in arr) {

    if (num == null) {
      continue;
    }

    if (num % 2 == 0) {
      sum += num;
    } else {
      sum -= num;
    }
  }

  return sum;
}


// =================================================
// Q3
// Create a function that performs arithmetic
// operation using switch.
//
// operations:
// "+" "-" "*" "/"
// =================================================
num calculator(num a, num b, String op){

  switch(op) {
    case '+':
      return a + b;

    case '-':
      return a - b;

    case '*':
      return a * b;

    case '/':
      return a / b;

    default:
      return 0;
  }

}



// =================================================
// Q4
// Return a formatted string:
// "Customer Rahul from Delhi is Premium"
// =================================================
String customerSummary(Customer c){

  return "Customer ${c.name} from ${c.city} is ${c.category}";

}



// =================================================
// Q5
// Using if/else,
// return category message:
//
// Premium -> "High Value Customer"
// otherwise -> "Regular Customer"
// =================================================
String categoryCheck(Customer c){

  if (c.category == "Premium") {
    return "High Value Customer";
  } else {
    return "Regular Customer";
  }

}



// =================================================
// Q6
// Demonstrate inheritance.
//
// Create a subclass "VIPCustomer"
// that extends Customer and adds property discount.
//
// Return discount value.
// =================================================

class VIPCustomer extends Customer {

  int discount;

  VIPCustomer(
    String name,
    int id,
    int age,
    String category,
    String city,
    this.discount
  ) : super(name, id, age, category, city);

}

int vipDiscount(){

  VIPCustomer vip =
      VIPCustomer("Aman", 102, 30, "VIP", "Mumbai", 25);

  return vip.discount;

}



// =================================================
// Q7
// Demonstrate mixin usage.
//
// Create a mixin that provides method:
// greet() -> "Welcome Customer"
//
// Apply mixin to a class and return message.
// =================================================

mixin GreetingMixin {

  String greet() {
    return "Welcome Customer";
  }

}

class Client with GreetingMixin {}

String mixinDemo(){

  Client c = Client();

  return c.greet();

}



// =================================================
// Q8
// Using scope concept,
// create a local variable inside function
// and return its value.
// =================================================
int scopeDemo(){

  int localVar = 100;

  return localVar;

}



// =================================================
// Q9
// Create a Future that resolves AFTER 2 seconds.
//
// If average of nums > 10
// return "Good Dataset"
// otherwise "Small Dataset"
// =================================================
Future<String> analyzeNumbers(List<int?> arr) async {

  await Future.delayed(Duration(seconds: 2));

  int sum = 0;
  int count = 0;

  for (var num in arr) {

    if (num != null) {
      sum += num;
      count++;
    }
  }

  double avg = sum / count;

  if (avg > 10) {
    return "Good Dataset";
  } else {
    return "Small Dataset";
  }

}



// =================================================
// Q10
// Consume analyzeNumbers() using async/await
// and print result in uppercase.
// =================================================
Future<void> reportDataset(List<int?> arr) async {

  String result = await analyzeNumbers(arr);

  print(result.toUpperCase());

}



// =================================================
// DRIVER FUNCTION (DO NOT MODIFY)
// =================================================
void driver() async {

  print("Q1: ${safeSquareSum(nums)}");

  print("Q2: ${sumEven(nums)}");

  print("Q3: ${calculator(10,5,'+')}");

  print("Q4: ${customerSummary(cust)}");

  print("Q5: ${categoryCheck(cust)}");

  print("Q6: ${vipDiscount()}");

  print("Q7: ${mixinDemo()}");

  print("Q8: ${scopeDemo()}");

  print("Q9: ${await analyzeNumbers(nums)}");

  await reportDataset(nums);
}


void main(){
  driver();
}