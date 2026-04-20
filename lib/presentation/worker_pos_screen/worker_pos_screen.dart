
import '../../core/app_export.dart';
import './widgets/pos_cart_panel_widget.dart';
import './widgets/pos_category_bar_widget.dart';
import './widgets/pos_debt_dialog_widget.dart';
import './widgets/pos_header_widget.dart';
import './widgets/pos_menu_grid_widget.dart';

class WorkerPosScreen extends StatefulWidget {
  const WorkerPosScreen({super.key});

  @override
  State<WorkerPosScreen> createState() => _WorkerPosScreenState();
}

class _WorkerPosScreenState extends State<WorkerPosScreen>
    with TickerProviderStateMixin {
  // TODO: Replace with Riverpod/Bloc for production
  String _selectedCategory = 'all';
  final List<Map<String, dynamic>> _cartItems = [];
  bool _isSyncing = false;
  int _transactionCount = 0;
  double _dailyTotal = 847.50;

  late AnimationController _syncController;

  // Mock menu data
  final List<Map<String, dynamic>> _menuMaps = [
    {
      'id': 'm1',
      'name': 'قهوة عربية',
      'nameEn': 'Arabic Coffee',
      'price': 8.0,
      'category': 'coffee',
      'available': true,
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_14fa78d79-1772889720999.png',
      'semanticLabel':
          'Cup of traditional Arabic coffee in white porcelain cup on wooden surface',
    },
    {
      'id': 'm2',
      'name': 'كابتشينو',
      'nameEn': 'Cappuccino',
      'price': 15.0,
      'category': 'coffee',
      'available': true,
      'imageUrl':
          'https://images.unsplash.com/photo-1451647626060-8cc2b22bc4b6',
      'semanticLabel': 'Cappuccino with latte art in a brown ceramic cup',
    },
    {
      'id': 'm3',
      'name': 'لاتيه',
      'nameEn': 'Latte',
      'price': 16.0,
      'category': 'coffee',
      'available': true,
      'imageUrl':
          'https://images.unsplash.com/photo-1592036288930-02d0bce6de31',
      'semanticLabel': 'Creamy latte in a tall glass with milk foam on top',
    },
    {
      'id': 'm4',
      'name': 'إسبريسو',
      'nameEn': 'Espresso',
      'price': 10.0,
      'category': 'coffee',
      'available': true,
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_172374c19-1772183003036.png',
      'semanticLabel':
          'Small espresso shot in a white ceramic cup with crema on top',
    },
    {
      'id': 'm5',
      'name': 'تشيز كيك',
      'nameEn': 'Cheesecake',
      'price': 22.0,
      'category': 'food',
      'available': true,
      'imageUrl':
          'https://images.unsplash.com/photo-1627033266069-c308955b2fea',
      'semanticLabel':
          'Slice of New York cheesecake with berry topping on white plate',
    },
    {
      'id': 'm6',
      'name': 'كرواسان',
      'nameEn': 'Croissant',
      'price': 12.0,
      'category': 'food',
      'available': true,
      'imageUrl':
          'https://images.unsplash.com/photo-1720705033886-ce38dd0d0765',
      'semanticLabel': 'Golden buttery croissant on a wooden board',
    },
    {
      'id': 'm7',
      'name': 'عصير برتقال',
      'nameEn': 'Orange Juice',
      'price': 14.0,
      'category': 'cold',
      'available': true,
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_19084ce25-1773176609621.png',
      'semanticLabel':
          'Fresh squeezed orange juice in a tall glass with orange slices',
    },
    {
      'id': 'm8',
      'name': 'موهيتو',
      'nameEn': 'Mojito',
      'price': 18.0,
      'category': 'cold',
      'available': false,
      'imageUrl':
          'https://images.unsplash.com/photo-1652780093319-559c3b12225a',
      'semanticLabel':
          'Mojito mocktail with mint leaves and lime in a tall glass',
    },
    {
      'id': 'm9',
      'name': 'شاي أخضر',
      'nameEn': 'Green Tea',
      'price': 9.0,
      'category': 'hot',
      'available': true,
      'imageUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_13080ee3c-1765494044674.png',
      'semanticLabel': 'Green tea in a transparent glass cup with steam rising',
    },
    {
      'id': 'm10',
      'name': 'شاي بالحليب',
      'nameEn': 'Milk Tea',
      'price': 11.0,
      'category': 'hot',
      'available': true,
      'imageUrl':
          'https://images.unsplash.com/photo-1673656866794-2ca9ee265887',
      'semanticLabel': 'Creamy milk tea in a white ceramic mug',
    },
    {
      'id': 'm11',
      'name': 'كيك شوكولاتة',
      'nameEn': 'Chocolate Cake',
      'price': 25.0,
      'category': 'food',
      'available': true,
      'imageUrl':
          'https://images.unsplash.com/photo-1643974148663-aa2e2feb883c',
      'semanticLabel':
          'Rich chocolate layer cake with dark ganache frosting on white plate',
    },
    {
      'id': 'm12',
      'name': 'أمريكانو',
      'nameEn': 'Americano',
      'price': 12.0,
      'category': 'coffee',
      'available': true,
      'imageUrl':
          'https://images.unsplash.com/photo-1592920704646-99d0d6792133',
      'semanticLabel': 'Black Americano coffee in a large white mug',
    },
  ];

  List<Map<String, dynamic>> get _filteredMenu {
    if (_selectedCategory == 'all') return _menuMaps;
    return _menuMaps
        .where((item) => item['category'] == _selectedCategory)
        .toList();
  }

  double get _cartTotal {
    return _cartItems.fold(
      0,
      (sum, item) => sum + (item['price'] as double) * (item['qty'] as int),
    );
  }

  void _addToCart(Map<String, dynamic> item) {
    if (!(item['available'] as bool)) return;
    setState(() {
      final idx = _cartItems.indexWhere((c) => c['id'] == item['id']);
      if (idx >= 0) {
        _cartItems[idx]['qty'] = (_cartItems[idx]['qty'] as int) + 1;
      } else {
        _cartItems.add({...item, 'qty': 1});
      }
    });
  }

  void _removeFromCart(String id) {
    setState(() {
      final idx = _cartItems.indexWhere((c) => c['id'] == id);
      if (idx >= 0) {
        if ((_cartItems[idx]['qty'] as int) > 1) {
          _cartItems[idx]['qty'] = (_cartItems[idx]['qty'] as int) - 1;
        } else {
          _cartItems.removeAt(idx);
        }
      }
    });
  }

  void _clearCart() {
    setState(() => _cartItems.clear());
  }

  Future<void> _confirmSale() async {
    if (_cartItems.isEmpty) return;
    setState(() => _isSyncing = true);
    // TODO: Replace with real cloud sync API call
    await Future.delayed(const Duration(milliseconds: 1500));
    setState(() {
      _isSyncing = false;
      _transactionCount++;
      _dailyTotal += _cartTotal;
      _cartItems.clear();
    });
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('✓ تم تسجيل البيع وإرساله للمدير')),
      );
    }
  }

  Future<void> _recordDebt() async {
    if (_cartItems.isEmpty) return;
    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (_) => PosDebtDialogWidget(total: _cartTotal),
    );
    if (result != null) {
      setState(() => _isSyncing = true);
      // TODO: Replace with real cloud sync API call
      await Future.delayed(const Duration(milliseconds: 1500));
      setState(() {
        _isSyncing = false;
        _cartItems.clear();
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✓ تم تسجيل دين ${result['name']} وإرساله للمدير'),
          ),
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _syncController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat();
  }

  @override
  void dispose() {
    _syncController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width >= 600;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            PosHeaderWidget(
              dailyTotal: _dailyTotal,
              transactionCount: _transactionCount,
              isSyncing: _isSyncing,
              syncController: _syncController,
              onLogout: () => Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.signUpLoginScreen,
                (_) => false,
              ),
            ),
            PosCategoryBarWidget(
              selectedCategory: _selectedCategory,
              onCategorySelected: (cat) =>
                  setState(() => _selectedCategory = cat),
            ),
            Expanded(
              child: isTablet ? _buildTabletLayout() : _buildPhoneLayout(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhoneLayout() {
    return Column(
      children: [
        Expanded(
          child: PosMenuGridWidget(
            items: _filteredMenu,
            cartItems: _cartItems,
            onAddToCart: _addToCart,
            crossAxisCount: 2,
          ),
        ),
        PosCartPanelWidget(
          cartItems: _cartItems,
          cartTotal: _cartTotal,
          isSyncing: _isSyncing,
          onRemove: _removeFromCart,
          onClear: _clearCart,
          onConfirmSale: _confirmSale,
          onRecordDebt: _recordDebt,
        ),
      ],
    );
  }

  Widget _buildTabletLayout() {
    return Row(
      children: [
        Expanded(
          flex: 6,
          child: PosMenuGridWidget(
            items: _filteredMenu,
            cartItems: _cartItems,
            onAddToCart: _addToCart,
            crossAxisCount: 3,
          ),
        ),
        Container(width: 1, color: AppTheme.outlineVariant),
        SizedBox(
          width: 320,
          child: PosCartPanelWidget(
            cartItems: _cartItems,
            cartTotal: _cartTotal,
            isSyncing: _isSyncing,
            onRemove: _removeFromCart,
            onClear: _clearCart,
            onConfirmSale: _confirmSale,
            onRecordDebt: _recordDebt,
            isTablet: true,
          ),
        ),
      ],
    );
  }
}
