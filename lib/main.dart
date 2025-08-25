import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class Category {
  final String name;
  final IconData icon;
  final double amount;
  final int percentage;

  Category({
    required this.name,
    required this.icon,
    required this.amount,
    required this.percentage,
  });
}

class Transaction {
  final String name;
  final String category;
  final String date;
  final double amount;
  final String icon;
  final Color color;
  final String description;
  final String type;

  Transaction({
    required this.name,
    required this.category,
    required this.date,
    required this.amount,
    required this.icon,
    required this.color,
    required this.description,
    required this.type,
  });

  bool get isExpense => amount < 0;

  double get absoluteAmount => amount.abs();
}

class ChartDataPoint {
  final String period;
  final double amount;
  final String week;

  ChartDataPoint({
    required this.period,
    required this.amount,
    required this.week,
  });
}

void main() {
  runApp(EwalletApp());
}

class EwalletApp extends StatefulWidget {
  const EwalletApp({super.key});

  @override
  State<EwalletApp> createState() => _EwalletAppState();
}

class _EwalletAppState extends State<EwalletApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: MainScreen());
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedBottomIndex = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        height: 80,
        color: Color(0xFF1C1C1E),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildBottomNavItem(Icons.home_outlined, 0),
            _buildBottomNavItem(Icons.pie_chart_outline, 1),
            _buildBottomNavItem(Icons.credit_card, 2, isActive: true),
            _buildBottomNavItem(Icons.chat_bubble_outline, 3),
            _buildBottomNavItem(Icons.person_outline, 4),
          ],
        ),
      ),
      body: SpendingScreen(),
    );
  }

  Widget _buildBottomNavItem(
    IconData icon,
    int index, {
    bool isActive = false,
  }) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isActive ? Colors.blue : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(
        icon,
        color: isActive ? Colors.white : Colors.white70,
        size: 24,
      ),
    );
  }
}

class SpendingScreen extends StatelessWidget {
  SpendingScreen({super.key});

  List<ChartDataPoint> chartData = [
    ChartDataPoint(period: '2-8', amount: 120.0, week: 'Week 1'),
    ChartDataPoint(period: '9-15', amount: 85.0, week: 'Week 2'),
    ChartDataPoint(period: '16-22', amount: 95.0, week: 'Week 3'),
    ChartDataPoint(period: '23-29', amount: 110.0, week: 'Week 4'),
    ChartDataPoint(period: '30-1', amount: 90.0, week: 'Week 5'),
  ];

  List<Category> categories = [
    Category(
      name: 'All',
      icon: Icons.grid_view,
      amount: 500.00,
      percentage: 100,
    ),
    Category(
      name: 'Food',
      icon: Icons.restaurant,
      amount: 180.50,
      percentage: 36,
    ),
    Category(
      name: 'Transport',
      icon: Icons.directions_car,
      amount:  95.20,
      percentage: 19,
    ),
    Category(
      name: 'Entertainment',
      icon: Icons.movie,
      amount: 124.30,
      percentage: 25,
    ),
  ];

  List<Transaction> transactions = [
    Transaction(name: 'Netflix', category: 'Entertainment', date: '1st Jan at 7:20pm', amount: -15.99, icon: 'N', color: Colors.red, description: 'Monthly subscription', type: 'Recurring'),
    Transaction(
      name: 'Google',
      category: 'Technology',
      date: '1st Jan at 6:15pm',
      amount: -100.00,
      icon: 'G',
      color: Colors.blue,
      description: 'Google Workspace',
      type: 'Business',
    ),
    Transaction(
      name: 'Namecheap',
      category: 'Technology',
      date: '31st Dec at 3:45pm',
      amount: -25.47,
      icon: 'N',
      color: Colors.orange,
      description: 'Domain renewal',
      type: 'Business',
    ),
    Transaction(
      name: 'Starbucks',
      category: 'Food',
      date: '30th Dec at 9:30am',
      amount: -8.75,
      icon: 'S',
      color: Colors.green,
      description: 'Coffee & pastry',
      type: 'Food & Drink',
    ),
    Transaction(
      name: 'Uber',
      category: 'Transport',
      date: '29th Dec at 8:45pm',
      amount: -24.60,
      icon: 'U',
      color: Colors.black,
      description: 'Ride to downtown',
      type: 'Transportation',
    ),
    Transaction(
      name: 'Amazon',
      category: 'Shopping',
      date: '28th Dec at 2:15pm',
      amount: -67.80,
      icon: 'A',
      color: Colors.orange[700]!,
      description: 'Electronics & books',
      type: 'Online Shopping',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1C1C1E),
      appBar: AppBar(
        backgroundColor: Color(0xFF1C1C1E),
        elevation: 0,
        leading: Icon(Icons.arrow_back_ios, color: Colors.white),
        title: Text(
          'Spending',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.filter_list, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.more_vert, color: Colors.white),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.credit_card,
                              color: Colors.white,
                              size: 20,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Total Spends',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.9),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Text(
                          '\$500.00',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          '+12% from last month',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.8),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.account_balance_wallet,
                              color: Colors.white,
                              size: 20,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Available Balance',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.9),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Text(
                          '\$20,000.00',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Updated 2 hour ago',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.8),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Color(0xFF2C2C2E),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.trending_down,
                              color: Colors.red,
                              size: 20,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Daily Average',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Text(
                          '\$16.13',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Color(0xFF2C2C2E),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.receipt, color: Colors.green, size: 20),
                            SizedBox(width: 8),
                            Text(
                              'Transactions',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Text(
                          '\$16.13',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),
            Container(
              height: 220,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Color(0xFF2C2C2E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Weekly Spending Trend',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 16),
                  Expanded(
                    child: BarChart(
                      BarChartData(
                        maxY: 140,
                        alignment: BarChartAlignment.spaceAround,
                        barTouchData: BarTouchData(enabled: false),
                        titlesData: FlTitlesData(
                          show: true,
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                return Padding(
                                  padding: EdgeInsets.only(top: 8),
                                  child: Text(
                                    chartData[value.toInt()].period,
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 40,
                              getTitlesWidget: (value, meta) {
                                return Padding(
                                  padding: EdgeInsets.only(top: 8),
                                  child: Text(
                                    '\$${value.toInt()}',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 10,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          topTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                        ),
                        gridData: FlGridData(show: false),
                        borderData: FlBorderData(show: false),
                        barGroups: chartData.asMap().entries.map((element) {
                          return BarChartGroupData(
                            x: element.key,
                            barRods: [
                              BarChartRodData(
                                toY: element.value.amount,
                                color: element.key == 1
                                    ? Colors.orange
                                    : Colors.blue,
                                width: 24,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: categories.asMap().entries.map((element) {
                  return _buildCategoryChip(element.value, element.key);
                }).toList(),
              ),
            ),

            SizedBox(height: 24,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Recent Transactions',style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600
                    ),),
                    Text('4 transactions this month',style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14
                    ),)
                  ],
                ),
                Row(
                  children: [
                    IconButton(onPressed: (){}, icon: Icon(Icons.search,color: Colors.white70,)),
                    IconButton(onPressed: (){}, icon: Icon(Icons.more_horiz,color: Colors.white70,))
                  ],
                )
              ],
            ),
            SizedBox(height: 16,),
            ...transactions.map((e) => _buildTransactionItem(e))
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(Category category, int index) {
    bool isSelected = index == 0;
    return Container(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 12),
      margin: EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: isSelected ? Colors.blue : Color(0xFF2C2C2E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            category.icon,
            color: isSelected ? Colors.white : Colors.white70,
          ),
          SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                category.name,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.white70,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text('\$${category.amount.toStringAsFixed(2)}',style: TextStyle(
                color: isSelected ? Colors.white : Colors.white70,

                fontSize: 12
              ),)
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(Transaction transaction){
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF2C2C2E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: transaction.color,
              borderRadius: BorderRadius.circular(12)
            ),
            child: Center(
              child: Text(transaction.icon,style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),),
            ),
          ),
          SizedBox(width: 16,),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(transaction.name,style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600
                ),),
                Text('${transaction.isExpense ? '-' : '+'}\$${transaction.absoluteAmount.toStringAsFixed(2)}',style: TextStyle(
                  color: transaction.isExpense ? Colors.red : Colors.green,
                  fontSize: 16,
                  fontWeight: FontWeight.w600
                ),)
              ],
            ),
            SizedBox(height: 4,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(transaction.description,style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14
                ),),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .1),
                    borderRadius: BorderRadius.circular(6)
                  ),
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 8,vertical: 2),
                  child: Text(transaction.type,style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),),
                )
              ],
            ),
            SizedBox(height: 2,),
            Text(transaction.date,style: TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),)
          ],))
        ],
      ),
    );
  }
}
