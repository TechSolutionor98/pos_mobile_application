import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tech_solutionor_pos/Models/CartItem.dart';
import 'package:tech_solutionor_pos/Provider/CartProvider.dart';
import 'package:tech_solutionor_pos/customs/ProductCard.dart';
import 'package:tech_solutionor_pos/customs/ProductDetailDialog.dart';
import 'package:tech_solutionor_pos/customs/toast.dart';
import 'package:tech_solutionor_pos/screens/CheckoutScreens/CartScreen.dart';
import 'package:tech_solutionor_pos/screens/home%20screens/PosHomeScreen.dart';
import 'package:tech_solutionor_pos/screens/home%20screens/PosHomeScreens/FindCustomer/FindCustomerScreen.dart';
import 'package:tech_solutionor_pos/screens/home%20screens/PosHomeScreens/NewInvoice/HoldCartItemsScreen.dart';

class Invoicehomescreen extends StatefulWidget {
  final String branch;
  final String counter;
  final String balance;
  final String? preSelectedCustomer;

  const Invoicehomescreen({
    required this.branch, 
    required this.counter, 
    required this.balance,
    this.preSelectedCustomer,
  });

  @override
  State<Invoicehomescreen> createState() => _InvoicehomescreenState();
}

class _InvoicehomescreenState extends State<Invoicehomescreen> {
  int totalItems = 0;
  int totalQty = 0;
  String selectedCategory = 'All Categories';
  List<String> categories = ['All Categories', 'Category 1', 'Category 2', 'Category 3','Category 4','Category 5','Category 6'];
  String? selectedCustomerName;
  late PageController _pageController;
  late ScrollController _categoryScrollController;

  final List<Map<String, dynamic>> products = [
    // Category 1 products
    {'name': 'Product 1', 'image': 'assets/images/posmachine.png', 'price': 15.00, 'quantity': 0, 'category': 'Category 1'},
    {'name': 'Product 2', 'image': 'assets/images/posmachine.png', 'price': 16.00, 'quantity': 0, 'category': 'Category 1'},
    {'name': 'Product 3', 'image': 'assets/images/posmachine.png', 'price': 17.00, 'quantity': 0, 'category': 'Category 1'},
    
    // Category 2 products
    {'name': 'Product 4', 'image': 'assets/images/posmachine.png', 'price': 18.00, 'quantity': 0, 'category': 'Category 2'},
    {'name': 'Product 5', 'image': 'assets/images/posmachine.png', 'price': 19.00, 'quantity': 0, 'category': 'Category 2'},
    {'name': 'Product 6', 'image': 'assets/images/posmachine.png', 'price': 20.00, 'quantity': 0, 'category': 'Category 2'},
    
    // Category 3 products
    {'name': 'Product 7', 'image': 'assets/images/posmachine.png', 'price': 21.00, 'quantity': 0, 'category': 'Category 3'},
    {'name': 'Product 8', 'image': 'assets/images/posmachine.png', 'price': 22.00, 'quantity': 0, 'category': 'Category 3'},
    {'name': 'Product 9', 'image': 'assets/images/posmachine.png', 'price': 23.00, 'quantity': 0, 'category': 'Category 3'},
    
    // Category 4 products
    {'name': 'Product 10', 'image': 'assets/images/posmachine.png', 'price': 24.00, 'quantity': 0, 'category': 'Category 4'},
    {'name': 'Product 11', 'image': 'assets/images/posmachine.png', 'price': 25.00, 'quantity': 0, 'category': 'Category 4'},
    
    // Category 5 products
    {'name': 'Product 12', 'image': 'assets/images/posmachine.png', 'price': 26.00, 'quantity': 0, 'category': 'Category 5'},
  ];

  List<Map<String, dynamic>> get filteredProducts {
    if (selectedCategory == 'All Categories') {
      return products;
    }
    return products.where((product) => product['category'] == selectedCategory).toList();
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _categoryScrollController = ScrollController();
    
    // Set pre-selected customer if provided
    if (widget.preSelectedCustomer != null) {
      selectedCustomerName = widget.preSelectedCustomer;
    }

    // Delay reading Provider until widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final cartProvider = Provider.of<CartProvider>(context, listen: false);
      await cartProvider.loadHeldCarts(); // ✅ load hold carts initially
      setState(() {
        totalItems = cartProvider.totalItems;
        totalQty = cartProvider.totalQty;
      });
    });
  }

  void _scrollToCategory(int index) {
    // Calculate the position to scroll to
    final itemWidth = 120.0; // Approximate width of each category button
    final screenWidth = MediaQuery.of(context).size.width;
    final scrollPosition = (itemWidth * index) - (screenWidth / 2) + (itemWidth / 2);
    
    _categoryScrollController.animateTo(
      scrollPosition.clamp(0.0, _categoryScrollController.position.maxScrollExtent),
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _categoryScrollController.dispose();
    super.dispose();
  }




  void addToCart(int index) {
    final product = products[index];
    Provider.of<CartProvider>(context, listen: false).addToCart(
      CartItem(
        name: product['name'],
        image: product['image'],
        price: product['price'],
      ),
    );


  setState(() {
  totalItems = Provider.of<CartProvider>(context, listen: false).totalItems;
  totalQty = Provider.of<CartProvider>(context, listen: false).totalQty;
  });
}


  final TextEditingController searchController = TextEditingController();
  bool searchByBarcode = false;




  @override
  Widget build(BuildContext context) {

    final isTablet = MediaQuery.of(context).size.width > 600;

    final cart = Provider.of<CartProvider>(context, listen: true);
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: SafeArea(
        child: Scaffold(
          appBar: PreferredSize(
            preferredSize:  Size.fromHeight(56.h),
            child: Container(
              color: Colors.green,
              padding:  EdgeInsets.symmetric(horizontal: 10.w),
              child: SafeArea(
                child: Row(
                  children: [
                    // Barcode icon container (left)
                    Container(
                      height: isTablet ? 38 : 40.h,
                      decoration: BoxDecoration(
                        color: searchByBarcode ? Colors.green : Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(isTablet ? 5 : 6.r),
                          bottomLeft: Radius.circular(isTablet ? 5 : 6.r),
                        ),
                        border: Border.all(color: searchByBarcode ? Colors.white : Colors.green),
                      ),
                      child: IconButton(
                        onPressed: () {
                          setState(() => searchByBarcode = true);
                        },
                        icon: Icon(
                          Icons.qr_code_scanner,
                          color: searchByBarcode ? Colors.white : Colors.black,
                        ),
                        iconSize: isTablet ? 20 : 22.w,  // this is KEY fix
                      ),
                    ),
        
                    // Search bar (center)
                    Expanded(
                      child: Container(
                        height: 40.h,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.symmetric(
                            horizontal: BorderSide(color: Colors.green),
                          ),
                        ),
                        alignment: Alignment.center,
                        child: TextField(
                          key: ValueKey(searchByBarcode), // force rebuild when value changes
                          controller: searchController,
                          keyboardType: searchByBarcode ? TextInputType.number : TextInputType.text,
                          textAlign: TextAlign.center,
                          style:  TextStyle(fontSize: isTablet ? 24 : 14.sp  ,fontFamily: "poppins"),
                          decoration: InputDecoration(
                            hintText: searchByBarcode
                                ? "Search by barcode..."
                                : "Search by products...",
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                    ),
        
                    // Search icon container (right)
                    Container(
                      height: isTablet ? 38 : 40.h,
                      decoration: BoxDecoration(
                        color: !searchByBarcode ? Colors.green : Colors.white,
                        borderRadius:  BorderRadius.only(
                          topRight: Radius.circular(6.r),
                          bottomRight: Radius.circular(6.r),
                        ),
                        border: Border.all(color: !searchByBarcode ? Colors.white : Colors.green),
                      ),
                      child: IconButton(
                        onPressed: () {
                          setState(() => searchByBarcode = false);
                        },
                        icon: Icon(
                          Icons.search,
                          color: !searchByBarcode ? Colors.white : Colors.black,
                        ),
                        iconSize: isTablet ? 20 : 22.w,  // this is KEY fix
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          body: Column(
            children: [
              Padding(
                padding:  EdgeInsets.all(10.0.w),
                child: Column(
                  children: [
        
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: 39.h,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(6.r),
                            border: Border.all(color: Colors.green),
                          ),
                          child: TextButton.icon(
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 0),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.r)),
                              minimumSize: Size(0, 0),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            onPressed: () {
                              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>PosHomeScreen(branch: "", counter: "", balance: "")));
                            },
                            icon: Icon(Icons.arrow_back, size: isTablet ? 20 : 12.w, color: Colors.white),
                            label: Text("Home", style: TextStyle(fontSize: isTablet ? 14 : 15.sp, color: Colors.white, fontFamily: "poppins")),
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Refresh Button
                            // Container(
                            //   decoration: BoxDecoration(
                            //     color: Colors.green,
                            //     borderRadius: BorderRadius.only(
                            //       topLeft: Radius.circular(6.r),
                            //       bottomLeft: Radius.circular(6.r),
                            //     ),
                            //     border: Border.all(color: Colors.green),
                            //   ),
                            //   child: TextButton.icon(
                            //     onPressed: () {
                            //       // Your refresh logic
                            //     },
                            //     icon: Icon(Icons.refresh, color: Colors.white,size: isTablet? 20 :15.w,),
                            //     label: Text("Refresh", style: TextStyle(color: Colors.white,fontFamily: "poppins",fontSize: isTablet ? 14 : 15.sp,)),
                            //   ),
                            // ),
        
                            // Add Customer Button
                            Container(
                              height: 39.h,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(6.r),
                                border: Border.all(color: Colors.green),
                              ),
                              child: TextButton.icon(
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 0),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.r)),
                                  minimumSize: Size(0, 0),
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                onPressed: () async {
                                  final result = await Navigator.push(
                                    context, 
                                    MaterialPageRoute(builder: (context) => FindCustomerScreen())
                                  );
                                  if (result != null) {
                                    final prefs = await SharedPreferences.getInstance();
                                    await prefs.setString('selected_customer_name', result['name']);
                                    setState(() {
                                      selectedCustomerName = result['name'];
                                    });
                                  }
                                },
                                icon: Icon(Icons.person_add, color: Colors.black, size: isTablet ? 20 : 12.w),
                                label: Text(
                                  "Add",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontFamily: "poppins",
                                    fontSize: isTablet ? 14 : 15.sp,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 8.w),
        
                            // Hold Button
                            Consumer<CartProvider>(
                              builder: (context, cart, _) {
                                return Stack(
                                  children: [
                                    Container(
                                      height: 39.h,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.only(
                                          topRight: Radius.circular(6.r),
                                          bottomRight: Radius.circular(6.r),
                                          bottomLeft: Radius.circular(6.r),
                                          topLeft: Radius.circular(6.r),
                                        ),
                                        border: Border.all(color: Colors.green),
                                      ),
                                      child: TextButton.icon(
                                        style: TextButton.styleFrom(
                                          padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 0),
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.r)),
                                          minimumSize: Size(0, 0),
                                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                        ),
                                        onPressed: () async {
                                          final cart = Provider.of<CartProvider>(context, listen: false);

                                          // Save the original invoice number before opening hold
                                          final originalInvoice = cart.currentInvoiceNumber;

                                          await Navigator.push(
                                            context,
                                            MaterialPageRoute(builder: (_) => HoldCartItemsScreen()),
                                          );

                                          // After returning, restore the original invoice number
                                          cart.restoreOriginalInvoiceNumber();
                                          await cart.loadHeldCarts(); // ✅ refresh held carts if needed
                                        },

                                        icon: Icon(Icons.pan_tool, color: Colors.black, size: isTablet ? 20 : 12.w),
                                        label: Text(
                                          "Hold",
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontFamily: "poppins",
                                            fontSize: isTablet ? 14 : 15.sp,
                                          ),
                                        ),
                                      ),
                                    ),
                                    if (cart.heldCartCount > 0)
                                      Positioned(
                                        top: 0,
                                        right: 0,
                                        child: CircleAvatar(
                                          radius: 10,
                                          backgroundColor: Colors.red,
                                          child: Text(
                                            '${cart.heldCartCount}',
                                            style: TextStyle(fontSize: 12, color: Colors.white),
                                          ),
                                        ),
                                      ),
                                  ],
                                );
                              },
                            ),



                          ],
                        ),
        
                      ],
                    ),
        
                  ],
                ),
              ),
              // Branch and Counter
              Column(
                children: [
                  // Branch and Counter Row (unchanged)
                  // Padding(
                  //   padding:  EdgeInsets.symmetric(horizontal: 2.w),
                  //   child: Container(
                  //     padding:  EdgeInsets.all(5.w),
                  //     color: Colors.green,
                  //     child: Row(
                  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //       children: [
                  //         Text("Branch: ${widget.branch}", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white,fontFamily: "poppins",fontSize: isTablet ? 14 : 15.sp,)),
                  //         Container(width: 3.w, height: 20.h, color: Colors.white),
                  //         Consumer<CartProvider>(
                  //           builder: (context, cart, _) {
                  //             return Text(
                  //               cart.currentInvoiceNumber,
                  //               style: TextStyle(
                  //                 fontSize: isTablet ? 14 : 15.sp,
                  //                 backgroundColor: Colors.green,
                  //                 color: Colors.white,
                  //                 fontFamily: "poppins",
                  //                 decoration: TextDecoration.underline,
                  //                 decorationColor: Colors.white,
                  //               ),
                  //             );
                  //           },
                  //         ),
                  //         Container(width: 3.w, height: 20.h, color: Colors.white),
                  //         Text("Counter: ${widget.counter}", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white,fontFamily: "poppins",fontSize: isTablet ? 14 : 15.sp,)),
                  //       ],
                  //     ),
                  //   ),
                  // ),
        
                  // Category Bar
                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 2.w),
                    child: Container(
                      height: 45.h,
                      color: Colors.white,
                      child: ListView.separated(
                        controller: _categoryScrollController,
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length,
                        padding:  EdgeInsets.symmetric(horizontal: 0.w, vertical: 2.h),
                        separatorBuilder: (_, __) =>  SizedBox(width: 2.w),
                        itemBuilder: (_, index) {
                          final cat = categories[index];
                          final isSelected = selectedCategory == cat;
        
                          return GestureDetector(
                            onTap: () {
                              setState(() => selectedCategory = cat);
                              final categoryIndex = categories.indexOf(cat);
                              _pageController.animateToPage(
                                categoryIndex,
                                duration: Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                              _scrollToCategory(categoryIndex);
                            },
                            child: Container(
                              alignment: Alignment.center,
                              padding:  EdgeInsets.symmetric(horizontal: 12.w, vertical: 0.h),
                              decoration: BoxDecoration(
                                color: isSelected ? Colors.green : Colors.white,
                                border: Border.all(
                                  color: Colors.green,
                                  width: 1.w,
                                ),
                              ),
                              child: Text(
                                cat,
                                style: TextStyle(
                                    fontSize: isTablet ? 14 : 15.sp,
                                  color: isSelected ? Colors.white : Colors.green,
                                  fontWeight: FontWeight.bold,
                                    fontFamily: "poppins"
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 5.h),
                ],
              ),
        
              // Products Grid with PageView
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: categories.length,
                  onPageChanged: (index) {
                    setState(() {
                      selectedCategory = categories[index];
                    });
                    _scrollToCategory(index);
                  },
                  itemBuilder: (context, pageIndex) {
                    final categoryProducts = pageIndex == 0 
                        ? products // All Categories
                        : products.where((p) => p['category'] == categories[pageIndex]).toList();
                    
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      child: GridView.builder(
                        itemCount: categoryProducts.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: isTablet ? 4 : 3,
                          childAspectRatio: 0.8,
                          crossAxisSpacing: isTablet ? 12.w : 9.w,
                          mainAxisSpacing: isTablet ? 8.h : 4.h,
                        ),
                        itemBuilder: (_, index) => ProductCard(
                          name: categoryProducts[index]['name'],
                          image: categoryProducts[index]['image'],
                          price: categoryProducts[index]['price'],
            
                          // 👆 Tap: add default variant (price + quantity = 1, no discount)
                          onAdd: () {
                            Provider.of<CartProvider>(context, listen: false).addToCart(
                              CartItem(
                                name: categoryProducts[index]['name'],
                                image: categoryProducts[index]['image'],
                                price: categoryProducts[index]['price'],
                                quantity: 1,
                                discount: 0,
                                isPercentage: false,
                              ),
                            );
            
                            setState(() {
                              totalItems = Provider.of<CartProvider>(context, listen: false).totalItems;
                              totalQty = Provider.of<CartProvider>(context, listen: false).totalQty;
                            });
                            showToast("Added to cart", 15.sp);
                          },
            
                          // 👇 Long press: open dialog to customize item and override existing one
                          onLongPress: () async {
                            final result = await showDialog(
                              context: context,
                              builder: (context) => ProductDetailDialog(
                                name: categoryProducts[index]['name'],
                                image: categoryProducts[index]['image'],
                                initialPrice: categoryProducts[index]['price'],
                                initialQty: 1,
                                initialDiscount: 0,
                                isPercentage: false,
                                itemIndex: -1, // -1 to indicate it's a new item, not an update
                              ),
                            );
            
                            if (result == true) {
                              setState(() {
                                totalItems = Provider.of<CartProvider>(context, listen: false).totalItems;
                                totalQty = Provider.of<CartProvider>(context, listen: false).totalQty;
                              });
                            }
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          bottomNavigationBar: Consumer<CartProvider>(
            builder: (context, cart, _) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 6.w, vertical: 5.h),
                padding: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.green.withOpacity(0.1),
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    )
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                // Row(
                //   children: [
                //     Icon(Icons.shopping_bag, color: Colors.green, size: isTablet ? 20 : 18.w),
                //     SizedBox(width: 8.w),
                //     Text(
                //       "Total Items:",
                //       style: TextStyle(
                //         fontWeight: FontWeight.w600,
                //         fontFamily: "poppins",
                //         fontSize: isTablet ? 14 : 14.sp,
                //       ),
                //     ),
                //     Spacer(),
                //     Text(
                //       '$totalItems',
                //       style: TextStyle(
                //         color: Colors.green,
                //         fontWeight: FontWeight.bold,
                //         fontFamily: "poppins",
                //         fontSize: isTablet ? 14 : 14.sp,
                //       ),
                //     ),
                //   ],
                // ),
                // SizedBox(height: 5.h),
                // Row(
                //   children: [
                //     Icon(Icons.inventory_2, color: Colors.blue, size: isTablet ? 20 : 18.w),
                //     SizedBox(width: 8.w),
                //     Text(
                //       "Total Qty:",
                //       style: TextStyle(
                //         fontWeight: FontWeight.w600,
                //         fontFamily: "poppins",
                //         fontSize: isTablet ? 14 : 14.sp,
                //       ),
                //     ),
                //     Spacer(),
                //     Text(
                //       '$totalQty',
                //       style: TextStyle(
                //         color: Colors.blue,
                //         fontWeight: FontWeight.bold,
                //         fontFamily: "poppins",
                //         fontSize: isTablet ? 14 : 14.sp,
                //       ),
                //     ),
                //   ],
                // ),
                // Divider(height: 12.h),
                // Container(
                //   padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
                //   decoration: BoxDecoration(
                //     color: Colors.green.shade100,
                //     borderRadius: BorderRadius.circular(8.r),
                //   ),
                //   child: Row(
                //     children: [
                //       Icon(Icons.monetization_on, color: Colors.green.shade800, size: isTablet ? 20 : 18.w),
                //       SizedBox(width: 8.w),
                //       Text(
                //         "Total:",
                //         style: TextStyle(
                //           fontWeight: FontWeight.w700,
                //           fontFamily: "poppins",
                //           fontSize: isTablet ? 14 : 14.sp,
                //         ),
                //       ),
                //       Spacer(),
                //       Consumer<CartProvider>(
                //         builder: (context, cart, _) => Row(
                //           children: [
                //             Text(
                //               cart.totalPrice.toStringAsFixed(2),
                //               style: TextStyle(
                //                 fontWeight: FontWeight.bold,
                //                 color: Colors.green.shade800,
                //                 fontFamily: "poppins",
                //                 fontSize: isTablet ? 14 : 14.sp,
                //               ),
                //             ),
                //           ],
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
                InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => CartScreen(customerName: selectedCustomerName)));
                  },
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Left half: Quantity and Items
                        Row(
                          children: [
                            Icon(Icons.shopping_cart_checkout, color: Colors.white, size: isTablet ? 20 : 18.w),
                            SizedBox(width: 8.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      "Items: ${cart.totalItems}",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                        fontFamily: "poppins",
                                        fontSize: isTablet ? 14 : 13.sp,
                                      ),
                                    ),
                                    Text(
                                      " | ",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                        fontFamily: "poppins",
                                        fontSize: isTablet ? 14 : 13.sp,
                                      ),
                                    ),
                                    Text(
                                      "Qty: ${cart.items.fold(0, (sum, item) => sum + item.quantity)}",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                        fontFamily: "poppins",
                                        fontSize: isTablet ? 14 : 13.sp,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  selectedCustomerName ?? "Walk-in Customer",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    fontFamily: "poppins",
                                    fontSize: isTablet ? 11 : 10.sp,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        // Right half: Checkout-Total
                        Text(
                          "CHECKOUT - ${cart.totalPrice.toStringAsFixed(2)}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontFamily: "poppins",
                            fontSize: isTablet ? 14 : 15.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
        ),
      ),
    );
  }
}
