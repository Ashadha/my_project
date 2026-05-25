import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../models/user_profile.dart';
import '../providers/auth_provider.dart';
import '../providers/order_provider.dart';
import '../providers/user_profile_provider.dart';
import '../theme/app_colors.dart';
import '../utils/app_routes.dart';
import '../utils/responsive.dart';
import '../widgets/boutique_text_field.dart';
import '../widgets/glass_app_bar.dart';
import '../widgets/primary_button.dart';

/// Profile header, stats bento, grouped menus, logout (Stitch `user_profile`).
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, this.embeddedInShell = false});

  final bool embeddedInShell;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _selectedTab = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = context.read<AuthProvider>().user;
      if (user != null) {
        context.read<OrderProvider>().fetchUserOrders(user.uid);
      }
    });
  }

  Widget _buildQuickActionsGrid() {
    final items = [
      _QuickActionItem(
        icon: Icons.shopping_bag_outlined,
        label: 'Your Orders',
        onTap: () => setState(() => _selectedTab = 0),
        isSelected: _selectedTab == 0,
      ),
      _QuickActionItem(
        icon: Icons.person_outline_rounded,
        label: 'Your Account',
        onTap: () => setState(() => _selectedTab = 1),
        isSelected: _selectedTab == 1,
      ),
      _QuickActionItem(
        icon: Icons.location_on_outlined,
        label: 'Addresses',
        onTap: () => setState(() => _selectedTab = 2),
        isSelected: _selectedTab == 2,
      ),
      _QuickActionItem(
        icon: Icons.credit_card_outlined,
        label: 'Payments',
        onTap: () => setState(() => _selectedTab = 3),
        isSelected: _selectedTab == 3,
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 2.3,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) => items[index],
    );
  }

  Widget _buildSectionHeader() {
    String title = '';
    switch (_selectedTab) {
      case 0:
        title = 'Recent Orders';
        break;
      case 1:
        title = 'Account Details';
        break;
      case 2:
        title = 'Delivery Addresses';
        break;
      case 3:
        title = 'Payment Methods';
        break;
    }
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: GoogleFonts.manrope(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          color: AppColors.onSurface,
          letterSpacing: -0.5,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final h = Responsive(context).horizontalPadding;
    final bottomPad =
        (widget.embeddedInShell ? 100.0 : 32.0) +
        MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: GlassAppBar(
        centerTitle: widget.embeddedInShell,
        leading: widget.embeddedInShell
            ? const SizedBox(width: 48)
            : IconButton(
                onPressed: () {
                  if (Navigator.canPop(context)) {
                    Navigator.pop(context);
                  }
                },
                icon: const Icon(
                  Icons.arrow_back_rounded,
                  color: AppColors.primary,
                ),
              ),
        title: Text(
          'The Nocturnal Boutique',
          style: GoogleFonts.manrope(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
      body: Consumer<UserProfileProvider>(
        builder: (context, profileProvider, _) {
          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(h, 8, h, bottomPad),
            child: Column(
              children: [
                const SizedBox(height: 16),
                _buildProfileHeader(context),
                const SizedBox(height: 20),
                _buildQuickActionsGrid(),
                const SizedBox(height: 24),
                _buildSectionHeader(),
                const SizedBox(height: 16),
                if (_selectedTab == 0) ...[
                  _buildOrdersSection(context),
                ] else if (_selectedTab == 1) ...[
                  _buildAccountSection(context, profileProvider),
                ] else if (_selectedTab == 2) ...[
                  _buildAddressesSection(context, profileProvider),
                ] else if (_selectedTab == 3) ...[
                  _buildPaymentSection(context, profileProvider),
                ],
                const SizedBox(height: 32),
                _buildLogoutButton(context),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, auth, _) {
        final user = auth.user;
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                AppColors.primary,
                AppColors.secondary,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.15),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    width: 76,
                    height: 76,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 2.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: user?.photoURL != null
                        ? Image.network(
                            user!.photoURL!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => Container(
                              color: Colors.white.withValues(alpha: 0.2),
                              child: const Icon(Icons.person, size: 40, color: Colors.white),
                            ),
                          )
                        : Container(
                            color: Colors.white.withValues(alpha: 0.2),
                            child: const Icon(
                              Icons.person,
                              size: 40,
                              color: Colors.white,
                            ),
                          ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 26,
                      height: 26,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: InkWell(
                        onTap: () => _showEditProfileDialog(context),
                        child: const Icon(
                          Icons.edit,
                          size: 14,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello, ${user?.displayName ?? 'Nocturnal Member'} 👋',
                      style: GoogleFonts.manrope(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      user?.email ?? '',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        'PREMIUM MEMBER',
                        style: GoogleFonts.inter(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOrdersSection(BuildContext context) {
    return Consumer<OrderProvider>(
      builder: (context, orderProvider, _) {
        if (orderProvider.isLoading) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(32.0),
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          );
        }

        final orders = orderProvider.orders;

        if (orders.isEmpty) {
          return _buildEmptyState(
            icon: Icons.shopping_bag_outlined,
            message: 'No orders yet',
            actionLabel: 'Start Shopping',
            onAction: () => Navigator.pop(context),
          );
        }

        return Column(
          children: orders.map(
            (order) {
              // Determine status badge color
              Color badgeColor;
              Color textColor;
              switch (order.status.toLowerCase()) {
                case 'delivered':
                case 'confirmed':
                  badgeColor = AppColors.primary.withValues(alpha: 0.1);
                  textColor = AppColors.primary;
                  break;
                case 'pending':
                  badgeColor = Colors.amber.withValues(alpha: 0.1);
                  textColor = Colors.amber.shade900;
                  break;
                case 'cancelled':
                  badgeColor = AppColors.error.withValues(alpha: 0.1);
                  textColor = AppColors.error;
                  break;
                default:
                  badgeColor = AppColors.secondary.withValues(alpha: 0.1);
                  textColor = AppColors.secondary;
              }

              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.outlineVariant.withValues(alpha: 0.6),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.02),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Order header info
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Order #${order.id.substring(0, 8).toUpperCase()}',
                                style: GoogleFonts.manrope(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.onSurface,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${order.createdAt.toLocal()}'.split('.')[0],
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: badgeColor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              order.status.toUpperCase(),
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                                color: textColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1),
                    // Order items list
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          for (final item in order.items)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${item.quantity}x ${item.product.name}',
                                      style: GoogleFonts.inter(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.onSurfaceVariant,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Text(
                                    'LKR ${item.lineTotal.toStringAsFixed(2)}',
                                    style: GoogleFonts.inter(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.onSurface,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          const SizedBox(height: 8),
                          const Divider(),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Total amount',
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                              Text(
                                'LKR ${order.totalAmount.toStringAsFixed(2)}',
                                style: GoogleFonts.manrope(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w900,
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ).toList(),
        );
      },
    );
  }

  Widget _buildAccountSection(
    BuildContext context,
    UserProfileProvider profileProvider,
  ) {
    return Consumer<AuthProvider>(
      builder: (context, auth, _) {
        final user = auth.user;
        return Column(
          children: [
            _buildStatsSection(),
            const SizedBox(height: 20),
            // Profile details card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.outlineVariant.withValues(alpha: 0.6),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.015),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildDetailRow(
                    Icons.person_outline_rounded,
                    'Display Name',
                    user?.displayName ?? 'Not set',
                    onEdit: () => _showEditProfileDialog(context),
                  ),
                  const Divider(height: 24),
                  _buildDetailRow(
                    Icons.email_outlined,
                    'Email Address',
                    user?.email ?? 'Not set',
                  ),
                  const Divider(height: 24),
                  _buildDetailRow(
                    Icons.verified_user_outlined,
                    'Account Status',
                    'Active Member',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _MenuCard(
              items: [
                _MenuEntry(
                  icon: Icons.history_rounded,
                  iconBg: AppColors.primary.withValues(alpha: 0.1),
                  iconColor: AppColors.primary,
                  label: 'View Full Order History',
                  onTap: () => Navigator.pushNamed(context, AppRoutes.orderHistory),
                ),
                _MenuEntry(
                  icon: Icons.favorite_border_rounded,
                  iconBg: AppColors.tertiary.withValues(alpha: 0.1),
                  iconColor: AppColors.tertiary,
                  label: 'Wishlist',
                  onTap: () {},
                ),
              ],
            ),
            const SizedBox(height: 16),
            _MenuCard(
              items: [
                _MenuEntry(
                  icon: Icons.settings_outlined,
                  iconBg: AppColors.secondary.withValues(alpha: 0.1),
                  iconColor: AppColors.secondary,
                  label: 'Settings',
                  onTap: () {},
                ),
                _MenuEntry(
                  icon: Icons.help_outline_rounded,
                  iconBg: AppColors.onSurfaceVariant.withValues(alpha: 0.1),
                  iconColor: AppColors.onSurfaceVariant,
                  label: 'Support & Help',
                  onTap: () {},
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildDetailRow(
    IconData icon,
    String label,
    String value, {
    VoidCallback? onEdit,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.08),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: AppColors.primary, size: 20),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: GoogleFonts.manrope(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.onSurface,
                ),
              ),
            ],
          ),
        ),
        if (onEdit != null)
          IconButton(
            icon: const Icon(
              Icons.edit_outlined,
              size: 18,
              color: AppColors.primary,
            ),
            onPressed: onEdit,
          ),
      ],
    );
  }

  Widget _buildStatsSection() {
    return Consumer<UserProfileProvider>(
      builder: (context, profileProvider, _) {
        return Row(
          children: [
            Expanded(
              child: _StatTile(
                value: profileProvider.addresses.length.toString(),
                label: 'ADDRESSES',
                valueColor: AppColors.primary,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _StatTile(
                value: profileProvider.paymentCards.length.toString(),
                label: 'CARDS',
                valueColor: AppColors.tertiary,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildAddressesSection(
    BuildContext context,
    UserProfileProvider profileProvider,
  ) {
    final addresses = profileProvider.addresses;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _SectionLabel('DELIVERY ADDRESSES'),
            IconButton(
              onPressed: () => _showAddAddressDialog(context, profileProvider),
              icon: const Icon(Icons.add_circle, color: AppColors.primary),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (addresses.isEmpty)
          _buildEmptyState(
            icon: Icons.location_on_outlined,
            message: 'No addresses added yet',
            actionLabel: 'Add Address',
            onAction: () => _showAddAddressDialog(context, profileProvider),
          )
        else
          ...addresses.map(
            (address) => _AddressCard(
              address: address,
              onEdit: () =>
                  _showEditAddressDialog(context, profileProvider, address),
              onDelete: () =>
                  _deleteAddress(context, profileProvider, address.id),
              onSetDefault: () => profileProvider.setDefaultAddress(address.id),
            ),
          ),
      ],
    );
  }

  Widget _buildPaymentSection(
    BuildContext context,
    UserProfileProvider profileProvider,
  ) {
    final cards = profileProvider.paymentCards;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _SectionLabel('PAYMENT METHODS'),
            IconButton(
              onPressed: () => _showAddCardDialog(context, profileProvider),
              icon: const Icon(Icons.add_circle, color: AppColors.primary),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (cards.isEmpty)
          _buildEmptyState(
            icon: Icons.credit_card_outlined,
            message: 'No payment methods added yet',
            actionLabel: 'Add Card',
            onAction: () => _showAddCardDialog(context, profileProvider),
          )
        else
          ...cards.map(
            (card) => _PaymentCard(
              card: card,
              onEdit: () => _showEditCardDialog(context, profileProvider, card),
              onDelete: () => _deleteCard(context, profileProvider, card.id),
              onSetDefault: () =>
                  profileProvider.setDefaultPaymentCard(card.id),
            ),
          ),
      ],
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String message,
    required String actionLabel,
    required VoidCallback onAction,
  }) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        children: [
          Icon(icon, size: 48, color: AppColors.onSurfaceVariant),
          const SizedBox(height: 16),
          Text(
            message,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          PrimaryButton(
            label: actionLabel,
            fullWidth: false,
            onPressed: onAction,
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return Material(
      color: AppColors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(48),
      child: InkWell(
        onTap: () => context.read<AuthProvider>().signOut(),
        borderRadius: BorderRadius.circular(48),
        splashColor: AppColors.error.withValues(alpha: 0.1),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(48),
            border: Border.all(color: AppColors.error.withValues(alpha: 0.2)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.logout_rounded, color: AppColors.error),
              const SizedBox(width: 8),
              Text(
                'Logout',
                style: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.error,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showEditProfileDialog(BuildContext context) {
    final auth = context.read<AuthProvider>();
    final nameController = TextEditingController(
      text: auth.user?.displayName ?? '',
    );

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: AppColors.surfaceContainerHigh,
          title: Text(
            'Edit Profile',
            style: GoogleFonts.manrope(color: AppColors.onSurface),
          ),
          content: BoutiqueTextField(
            controller: nameController,
            label: 'Display Name',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            PrimaryButton(
              label: 'Save',
              fullWidth: false,
              onPressed: () async {
                await auth.updateProfile(nameController.text);
                if (ctx.mounted) {
                  Navigator.pop(ctx);
                }
              },
            ),
          ],
        );
      },
    );
  }

  void _showAddAddressDialog(
    BuildContext context,
    UserProfileProvider provider,
  ) {
    final labelController = TextEditingController();
    final streetController = TextEditingController();
    final cityController = TextEditingController();
    final stateController = TextEditingController();
    final postalController = TextEditingController();
    final phoneController = TextEditingController();
    bool isDefault = false;

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: AppColors.surfaceContainerHigh,
              title: Text(
                'Add Address',
                style: GoogleFonts.manrope(color: AppColors.onSurface),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    BoutiqueTextField(
                      controller: labelController,
                      label: 'Label (e.g., Home, Work)',
                    ),
                    const SizedBox(height: 12),
                    BoutiqueTextField(
                      controller: streetController,
                      label: 'Street Address',
                    ),
                    const SizedBox(height: 12),
                    BoutiqueTextField(
                      controller: cityController,
                      label: 'City',
                    ),
                    const SizedBox(height: 12),
                    BoutiqueTextField(
                      controller: stateController,
                      label: 'State',
                    ),
                    const SizedBox(height: 12),
                    BoutiqueTextField(
                      controller: postalController,
                      label: 'Postal Code',
                    ),
                    const SizedBox(height: 12),
                    BoutiqueTextField(
                      controller: phoneController,
                      label: 'Phone Number',
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Checkbox(
                          value: isDefault,
                          onChanged: (v) =>
                              setState(() => isDefault = v ?? false),
                          activeColor: AppColors.primary,
                        ),
                        Text(
                          'Set as default',
                          style: GoogleFonts.inter(color: AppColors.onSurface),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel'),
                ),
                PrimaryButton(
                  label: 'Save',
                  fullWidth: false,
                  onPressed: () async {
                    final address = UserAddress(
                      id: 'addr_${DateTime.now().millisecondsSinceEpoch}',
                      label: labelController.text,
                      streetAddress: streetController.text,
                      city: cityController.text,
                      state: stateController.text,
                      postalCode: postalController.text,
                      country: 'USA',
                      phoneNumber: phoneController.text,
                      isDefault: isDefault,
                    );
                    await provider.addAddress(address);
                    if (ctx.mounted) {
                      Navigator.pop(ctx);
                    }
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showEditAddressDialog(
    BuildContext context,
    UserProfileProvider provider,
    UserAddress address,
  ) {
    final labelController = TextEditingController(text: address.label);
    final streetController = TextEditingController(text: address.streetAddress);
    final cityController = TextEditingController(text: address.city);
    final stateController = TextEditingController(text: address.state);
    final postalController = TextEditingController(text: address.postalCode);
    final phoneController = TextEditingController(text: address.phoneNumber);
    bool isDefault = address.isDefault;

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: AppColors.surfaceContainerHigh,
              title: Text(
                'Edit Address',
                style: GoogleFonts.manrope(color: AppColors.onSurface),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    BoutiqueTextField(
                      controller: labelController,
                      label: 'Label (e.g., Home, Work)',
                    ),
                    const SizedBox(height: 12),
                    BoutiqueTextField(
                      controller: streetController,
                      label: 'Street Address',
                    ),
                    const SizedBox(height: 12),
                    BoutiqueTextField(
                      controller: cityController,
                      label: 'City',
                    ),
                    const SizedBox(height: 12),
                    BoutiqueTextField(
                      controller: stateController,
                      label: 'State',
                    ),
                    const SizedBox(height: 12),
                    BoutiqueTextField(
                      controller: postalController,
                      label: 'Postal Code',
                    ),
                    const SizedBox(height: 12),
                    BoutiqueTextField(
                      controller: phoneController,
                      label: 'Phone Number',
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Checkbox(
                          value: isDefault,
                          onChanged: (v) =>
                              setState(() => isDefault = v ?? false),
                          activeColor: AppColors.primary,
                        ),
                        Text(
                          'Set as default',
                          style: GoogleFonts.inter(color: AppColors.onSurface),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel'),
                ),
                PrimaryButton(
                  label: 'Save',
                  fullWidth: false,
                  onPressed: () async {
                    final updatedAddress = address.copyWith(
                      label: labelController.text,
                      streetAddress: streetController.text,
                      city: cityController.text,
                      state: stateController.text,
                      postalCode: postalController.text,
                      phoneNumber: phoneController.text,
                      isDefault: isDefault,
                    );
                    await provider.updateAddress(updatedAddress);
                    if (ctx.mounted) {
                      Navigator.pop(ctx);
                    }
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _deleteAddress(
    BuildContext context,
    UserProfileProvider provider,
    String addressId,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surfaceContainerHigh,
        title: Text(
          'Delete Address?',
          style: GoogleFonts.manrope(color: AppColors.onSurface),
        ),
        content: Text(
          'This action cannot be undone.',
          style: GoogleFonts.inter(color: AppColors.onSurfaceVariant),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              await provider.deleteAddress(addressId);
              if (ctx.mounted) {
                Navigator.pop(ctx);
              }
            },
            child: Text(
              'Delete',
              style: GoogleFonts.inter(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddCardDialog(BuildContext context, UserProfileProvider provider) {
    final nameController = TextEditingController();
    final numberController = TextEditingController();
    final monthController = TextEditingController();
    final yearController = TextEditingController();
    bool isDefault = false;

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: AppColors.surfaceContainerHigh,
              title: Text(
                'Add Payment Card',
                style: GoogleFonts.manrope(color: AppColors.onSurface),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    BoutiqueTextField(
                      controller: nameController,
                      label: 'Cardholder Name',
                    ),
                    const SizedBox(height: 12),
                    BoutiqueTextField(
                      controller: numberController,
                      label: 'Card Number',
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: BoutiqueTextField(
                            controller: monthController,
                            label: 'MM',
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: BoutiqueTextField(
                            controller: yearController,
                            label: 'YY',
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Checkbox(
                          value: isDefault,
                          onChanged: (v) =>
                              setState(() => isDefault = v ?? false),
                          activeColor: AppColors.primary,
                        ),
                        Text(
                          'Set as default',
                          style: GoogleFonts.inter(color: AppColors.onSurface),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel'),
                ),
                PrimaryButton(
                  label: 'Save',
                  fullWidth: false,
                  onPressed: () async {
                    final card = PaymentCard(
                      id: 'card_${DateTime.now().millisecondsSinceEpoch}',
                      cardHolderName: nameController.text,
                      cardNumber: numberController.text,
                      cardType: _detectCardType(numberController.text),
                      expiryMonth: monthController.text,
                      expiryYear: yearController.text,
                      isDefault: isDefault,
                      createdAt: DateTime.now(),
                    );
                    await provider.addPaymentCard(card);
                    if (ctx.mounted) {
                      Navigator.pop(ctx);
                    }
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showEditCardDialog(
    BuildContext context,
    UserProfileProvider provider,
    PaymentCard card,
  ) {
    final nameController = TextEditingController(text: card.cardHolderName);
    final monthController = TextEditingController(text: card.expiryMonth);
    final yearController = TextEditingController(text: card.expiryYear);
    bool isDefault = card.isDefault;

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: AppColors.surfaceContainerHigh,
              title: Text(
                'Edit Card',
                style: GoogleFonts.manrope(color: AppColors.onSurface),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    BoutiqueTextField(
                      controller: nameController,
                      label: 'Cardholder Name',
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: BoutiqueTextField(
                            controller: monthController,
                            label: 'MM',
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: BoutiqueTextField(
                            controller: yearController,
                            label: 'YY',
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Checkbox(
                          value: isDefault,
                          onChanged: (v) =>
                              setState(() => isDefault = v ?? false),
                          activeColor: AppColors.primary,
                        ),
                        Text(
                          'Set as default',
                          style: GoogleFonts.inter(color: AppColors.onSurface),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel'),
                ),
                PrimaryButton(
                  label: 'Save',
                  fullWidth: false,
                  onPressed: () async {
                    final updatedCard = card.copyWith(
                      cardHolderName: nameController.text,
                      expiryMonth: monthController.text,
                      expiryYear: yearController.text,
                      isDefault: isDefault,
                    );
                    await provider.updatePaymentCard(updatedCard);
                    if (ctx.mounted) {
                      Navigator.pop(ctx);
                    }
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _deleteCard(
    BuildContext context,
    UserProfileProvider provider,
    String cardId,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surfaceContainerHigh,
        title: Text(
          'Delete Card?',
          style: GoogleFonts.manrope(color: AppColors.onSurface),
        ),
        content: Text(
          'This action cannot be undone.',
          style: GoogleFonts.inter(color: AppColors.onSurfaceVariant),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              await provider.deletePaymentCard(cardId);
              if (ctx.mounted) {
                Navigator.pop(ctx);
              }
            },
            child: Text(
              'Delete',
              style: GoogleFonts.inter(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  String _detectCardType(String cardNumber) {
    if (cardNumber.startsWith('4')) return 'Visa';
    if (cardNumber.startsWith('5')) return 'MasterCard';
    if (cardNumber.startsWith('3')) return 'Amex';
    if (cardNumber.startsWith('6')) return 'Discover';
    return 'Unknown';
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Text(
          text,
          style: GoogleFonts.inter(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            letterSpacing: 3,
            color: AppColors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.value,
    required this.label,
    required this.valueColor,
  });

  final String value;
  final String label;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(48),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.1),
        ),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.manrope(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              color: valueColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 10,
              letterSpacing: 2,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuEntry {
  const _MenuEntry({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String label;
  final VoidCallback onTap;
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({required this.items});

  final List<_MenuEntry> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(48),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: items[i].onTap,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: items[i].iconBg,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(items[i].icon, color: items[i].iconColor),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          items[i].label,
                          style: GoogleFonts.inter(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: AppColors.onSurface,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right_rounded,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (i < items.length - 1)
              Divider(
                height: 1,
                indent: 72,
                endIndent: 20,
                color: AppColors.outlineVariant.withValues(alpha: 0.05),
              ),
          ],
        ],
      ),
    );
  }
}

class _AddressCard extends StatelessWidget {
  const _AddressCard({
    required this.address,
    required this.onEdit,
    required this.onDelete,
    required this.onSetDefault,
  });

  final UserAddress address;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onSetDefault;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: address.isDefault
              ? AppColors.primary.withValues(alpha: 0.5)
              : AppColors.outlineVariant.withValues(alpha: 0.6),
          width: address.isDefault ? 1.5 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.015),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.location_on_outlined, color: AppColors.primary, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      address.label,
                      style: GoogleFonts.manrope(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppColors.onSurface,
                      ),
                    ),
                    if (address.isDefault) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          'Default',
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                PopupMenuButton<String>(
                  icon: const Icon(
                    Icons.more_vert,
                    color: AppColors.onSurfaceVariant,
                  ),
                  onSelected: (value) {
                    switch (value) {
                      case 'edit':
                        onEdit();
                        break;
                      case 'delete':
                        onDelete();
                        break;
                      case 'default':
                        onSetDefault();
                        break;
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(value: 'edit', child: Text('Edit')),
                    if (!address.isDefault)
                      const PopupMenuItem(
                        value: 'default',
                        child: Text('Set as Default'),
                      ),
                    const PopupMenuItem(value: 'delete', child: Text('Delete')),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.only(left: 38.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    address.streetAddress,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${address.city}, ${address.state} ${address.postalCode}',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    address.country,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  if (address.phoneNumber.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.phone_outlined, size: 12, color: AppColors.onSurfaceVariant),
                        const SizedBox(width: 4),
                        Text(
                          address.phoneNumber,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaymentCard extends StatelessWidget {
  const _PaymentCard({
    required this.card,
    required this.onEdit,
    required this.onDelete,
    required this.onSetDefault,
  });

  final PaymentCard card;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onSetDefault;

  IconData _getCardIcon() {
    return Icons.credit_card_rounded;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: card.isDefault
              ? AppColors.primary.withValues(alpha: 0.5)
              : AppColors.outlineVariant.withValues(alpha: 0.6),
          width: card.isDefault ? 1.5 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.015),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(_getCardIcon(), color: AppColors.primary, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      card.cardType,
                      style: GoogleFonts.manrope(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppColors.onSurface,
                      ),
                    ),
                    if (card.isDefault) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          'Default',
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                PopupMenuButton<String>(
                  icon: const Icon(
                    Icons.more_vert,
                    color: AppColors.onSurfaceVariant,
                  ),
                  onSelected: (value) {
                    switch (value) {
                      case 'edit':
                        onEdit();
                        break;
                      case 'delete':
                        onDelete();
                        break;
                      case 'default':
                        onSetDefault();
                        break;
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(value: 'edit', child: Text('Edit')),
                    if (!card.isDefault)
                      const PopupMenuItem(
                        value: 'default',
                        child: Text('Set as Default'),
                      ),
                    const PopupMenuItem(value: 'delete', child: Text('Delete')),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              card.maskedCardNumber,
              style: GoogleFonts.manrope(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.onSurface,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cardholder',
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      card.cardHolderName,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.onSurface,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Expires',
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      card.formattedExpiry,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: card.isExpired
                            ? AppColors.error
                            : AppColors.onSurface,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionItem extends StatelessWidget {
  const _QuickActionItem({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.isSelected,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppColors.primary.withValues(alpha: 0.08) : AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected 
                  ? AppColors.primary.withValues(alpha: 0.5) 
                  : AppColors.outlineVariant.withValues(alpha: 0.6),
              width: isSelected ? 1.5 : 1.0,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isSelected 
                      ? AppColors.primary.withValues(alpha: 0.12) 
                      : AppColors.surfaceContainerLow,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: isSelected ? AppColors.primary : AppColors.onSurfaceVariant,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  style: GoogleFonts.manrope(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: isSelected ? AppColors.primary : AppColors.onSurface,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
