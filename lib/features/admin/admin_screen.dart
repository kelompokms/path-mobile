import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_assets.dart';
import '../../core/theme/app_button_styles.dart';
import '../../core/utils/date_format.dart';
import '../../core/widgets/confirm_dialog.dart';
import '../../core/widgets/page_frame.dart';
import 'admin_controller.dart';

const Color _adminPrimaryBlue = Color(0xFF4285F4);
const Color _adminAccentPurple = Color(0xFF8B5CF6);
const Color _adminBadgeRed = Color(0xFFEF4444);
const Color _adminBadgeGreen = Color(0xFF22C55E);

/// Halaman utama Dashboard Admin dengan 3 tab (Home, Anggota, Kalender).
class AdminScreen extends StatefulWidget {
  final AdminController? controller;

  const AdminScreen({super.key, this.controller});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  late final AdminController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? AdminController();
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _handleBack() {
    if (_controller.currentTab != 0) {
      _controller.setTab(0);
    } else {
      SystemNavigator.pop();
    }
  }

  void _openUserForm({AdminUser? user}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => _AdminUserFormPage(
          controller: _controller,
          existingUser: user,
        ),
      ),
    );
  }

  void _openEventForm() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => _AdminEventFormPage(controller: _controller),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final tabIndex = _controller.currentTab;
        final breadcrumb = [tabIndex == 2 ? 'Kalender' : 'Admin'];

        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) _handleBack();
          },
          child: Scaffold(
            backgroundColor: Colors.white,
            body: PageFrame(
              breadcrumb: breadcrumb,
              child: IndexedStack(
                index: tabIndex,
                children: [
                  _AdminHomeTab(controller: _controller),
                  _AdminAnggotaTab(
                    controller: _controller,
                    onAddUser: () => _openUserForm(),
                    onEditUser: (user) => _openUserForm(user: user),
                  ),
                  _AdminKalenderTab(
                    controller: _controller,
                    onAddEvent: _openEventForm,
                  ),
                ],
              ),
            ),
            bottomNavigationBar: _AdminBottomNavBar(
              currentIndex: tabIndex,
              onTap: _controller.setTab,
            ),
          ),
        );
      },
    );
  }
}

class _AdminBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _AdminBottomNavBar({
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final navItems = [
      (
        asset: AppAssets.navItems[0],
        fallback: Icons.home_outlined,
        fallbackActive: Icons.home,
      ),
      (
        asset: AppAssets.navItems[4],
        fallback: Icons.account_circle_outlined,
        fallbackActive: Icons.account_circle,
      ),
      (
        asset: AppAssets.navItems[3],
        fallback: Icons.calendar_today_outlined,
        fallbackActive: Icons.calendar_today,
      ),
    ];

    return DecoratedBox(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: onTap,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        indicatorColor: Colors.transparent,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
        height: 62,
        destinations: navItems
            .map(
              (item) => NavigationDestination(
                icon: _navIcon(item.asset.inactive, item.fallback),
                selectedIcon: _navIcon(item.asset.active, item.fallbackActive),
                label: item.asset.label,
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _navIcon(String path, IconData fallback) {
    return Image.asset(
      path,
      width: 24,
      height: 24,
      errorBuilder: (_, _, _) => Icon(fallback, size: 24, color: Colors.black),
    );
  }
}

/// Tab 0: Admin Home — statistik sekolah & ringkasan penggunaan AI.
class _AdminHomeTab extends StatelessWidget {
  final AdminController controller;

  const _AdminHomeTab({required this.controller});

  @override
  Widget build(BuildContext context) {
    final aiUsers = controller.homeAiUsers;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Rangkuman Statistik Sekolah',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          _buildStatsGrid(),
          const SizedBox(height: 24),
          const Text(
            'Ringkasan Penggunaan AI',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          _buildFilterAndSortRow(),
          const SizedBox(height: 10),
          if (aiUsers.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(
                child: Text(
                  'Belum ada data penggunaan AI',
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ),
            )
          else
            for (final user in aiUsers) ...[
              _AiUsageRow(user: user),
              const Divider(height: 1, thickness: 1, color: Colors.black12),
            ],
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _StatCard(
                  title: 'Total Guru',
                  badgeText: 'Pakai AI: ${controller.totalGuruAi}x',
                  badgeColor: _adminPrimaryBlue,
                  valueText: '${controller.totalGuru} Guru',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  title: 'Total Siswa',
                  badgeText: 'Pakai AI: ${controller.totalSiswaAi}x',
                  badgeColor: _adminAccentPurple,
                  valueText: '${controller.totalSiswa} Siswa',
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _StatCard(
                  title: 'Total Pakai AI (Semua)',
                  badgeText: 'Bulan ini',
                  badgeColor: _adminBadgeRed,
                  valueText: '${controller.totalAllAi} Kali',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  title: 'Total Event',
                  badgeText: controller.focusedMonthName,
                  badgeColor: _adminBadgeGreen,
                  valueText: '${controller.totalEventsInFocusedMonth} Event',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFilterAndSortRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Urutkan berdasarkan',
                style: TextStyle(fontSize: 10, color: Colors.black87),
              ),
              const SizedBox(height: 2),
              Container(
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.black54, width: 0.9),
                  ),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<AdminSortOption>(
                    value: controller.homeSort,
                    isExpanded: true,
                    isDense: true,
                    icon: const Icon(
                      Icons.keyboard_arrow_down,
                      size: 20,
                      color: Colors.black87,
                    ),
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                    items: AdminSortOption.values
                        .map(
                          (option) => DropdownMenuItem(
                            value: option,
                            child: Text(option.label),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) controller.setHomeSort(value);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        _RoleFilterRow(
          showGuru: controller.homeShowGuru,
          showSiswa: controller.homeShowSiswa,
          onToggle: controller.toggleHomeRoleFilter,
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String badgeText;
  final Color badgeColor;
  final String valueText;

  const _StatCard({
    required this.title,
    required this.badgeText,
    required this.badgeColor,
    required this.valueText,
  });

  @override
  Widget build(BuildContext context) {
    return _AdminSurfaceCard(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              _ColorBadge(text: badgeText, color: badgeColor),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            valueText,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

class _AiUsageRow extends StatelessWidget {
  final AdminUser user;

  const _AiUsageRow({required this.user});

  @override
  Widget build(BuildContext context) {
    final badgeColor = user.role == AdminUserRole.guru
        ? _adminPrimaryBlue
        : _adminAccentPurple;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          _UserAvatar(role: user.role, radius: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.displayNameWithRole,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  user.subtitle,
                  style: const TextStyle(fontSize: 11, color: Colors.black87),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          _ColorBadge(
            text: 'Pakai AI: ${user.aiUsageCount}x',
            color: badgeColor,
          ),
        ],
      ),
    );
  }
}

/// Tab 1: Admin Anggota — daftar guru dan siswa dengan pencarian & aksi CRUD.
class _AdminAnggotaTab extends StatefulWidget {
  final AdminController controller;
  final VoidCallback onAddUser;
  final ValueChanged<AdminUser> onEditUser;

  const _AdminAnggotaTab({
    required this.controller,
    required this.onAddUser,
    required this.onEditUser,
  });

  @override
  State<_AdminAnggotaTab> createState() => _AdminAnggotaTabState();
}

class _AdminAnggotaTabState extends State<_AdminAnggotaTab> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _confirmDelete(AdminUser user) async {
    final confirmed = await showConfirmDialog(
      context,
      title: 'Hapus Pengguna',
      message: 'Apakah Anda yakin ingin menghapus ${user.displayNameWithRole}?',
    );
    if (!confirmed || !mounted) return;
    widget.controller.deleteUser(user.id);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('${user.username} berhasil dihapus.')),
      );
  }

  void _showUserDetail(AdminUser user) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            _UserAvatar(role: user.role, radius: 18),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                user.displayNameWithRole,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DetailLine(label: 'Email', value: user.email),
            _DetailLine(label: 'Telepon', value: user.phone),
            _DetailLine(label: 'Keterangan', value: user.subtitle),
            _DetailLine(
              label: 'Penggunaan AI',
              value: '${user.aiUsageCount} kali',
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: AppButtonStyles.softCompact,
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final users = widget.controller.filteredAnggotaUsers;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Daftar Guru dan Siswa',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
              _CompactActionButton(
                label: 'Tambah data',
                onPressed: widget.onAddUser,
              ),
            ],
          ),
          const SizedBox(height: 8),
          _RoleFilterRow(
            showGuru: widget.controller.anggotaShowGuru,
            showSiswa: widget.controller.anggotaShowSiswa,
            onToggle: widget.controller.toggleAnggotaRoleFilter,
          ),
          const SizedBox(height: 12),
          _buildSearchField(),
          const SizedBox(height: 8),
          Expanded(
            child: users.isEmpty
                ? const Center(
                    child: Text(
                      'Tidak ada data guru atau siswa yang cocok',
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.only(bottom: 12),
                    itemCount: users.length,
                    separatorBuilder: (_, _) => const Divider(
                      height: 1,
                      thickness: 1,
                      color: Colors.black12,
                    ),
                    itemBuilder: (context, index) {
                      final user = users[index];
                      return _AnggotaRow(
                        user: user,
                        onInfo: () => _showUserDetail(user),
                        onEdit: () => widget.onEditUser(user),
                        onDelete: () => _confirmDelete(user),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.black26),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F000000),
            blurRadius: 4,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: widget.controller.setAnggotaQuery,
        style: const TextStyle(fontSize: 12),
        decoration: InputDecoration(
          hintText: 'Cari nama guru/siswa, email, atau kelas',
          hintStyle: const TextStyle(fontSize: 11, color: Colors.black45),
          border: InputBorder.none,
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 11,
          ),
          suffixIcon: widget.controller.anggotaQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.close, size: 18),
                  onPressed: () {
                    _searchController.clear();
                    widget.controller.setAnggotaQuery('');
                  },
                )
              : null,
        ),
      ),
    );
  }
}

class _AnggotaRow extends StatelessWidget {
  final AdminUser user;
  final VoidCallback onInfo;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _AnggotaRow({
    required this.user,
    required this.onInfo,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          _UserAvatar(role: user.role, radius: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.displayNameWithRole,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  user.email,
                  style: const TextStyle(fontSize: 11, color: Colors.black87),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          _ActionIcon(
            icon: Icons.info_outline,
            tooltip: 'Detail',
            onPressed: onInfo,
          ),
          _ActionIcon(
            icon: Icons.edit_outlined,
            tooltip: 'Edit',
            onPressed: onEdit,
          ),
          _ActionIcon(
            icon: Icons.delete_outline,
            tooltip: 'Hapus',
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}

class _ActionIcon extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  const _ActionIcon({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      icon: Icon(icon, size: 20, color: Colors.black87),
      padding: const EdgeInsets.all(6),
      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
    );
  }
}

/// Halaman form Tambah Pengguna / Edit Pengguna.
class _AdminUserFormPage extends StatefulWidget {
  final AdminController controller;
  final AdminUser? existingUser;

  const _AdminUserFormPage({
    required this.controller,
    this.existingUser,
  });

  @override
  State<_AdminUserFormPage> createState() => _AdminUserFormPageState();
}

class _AdminUserFormPageState extends State<_AdminUserFormPage> {
  late final TextEditingController _usernameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _passwordController;
  late final TextEditingController _subtitleController;
  late AdminUserRole _role;
  bool _obscurePassword = true;

  bool get _isEditing => widget.existingUser != null;

  @override
  void initState() {
    super.initState();
    final user = widget.existingUser;
    _usernameController = TextEditingController(text: user?.username ?? '');
    _emailController = TextEditingController(text: user?.email ?? '');
    _phoneController = TextEditingController(text: user?.phone ?? '');
    _passwordController = TextEditingController(text: user?.password ?? '');
    _subtitleController = TextEditingController(text: user?.subtitle ?? '');
    _role = user?.role ?? AdminUserRole.siswa;
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _subtitleController.dispose();
    super.dispose();
  }

  void _save() {
    final username = _usernameController.text.trim();
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();
    final password = _passwordController.text;

    if (username.isEmpty || email.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Username dan Email wajib diisi.'),
          ),
        );
      return;
    }

    if (_isEditing) {
      widget.controller.updateUser(
        widget.existingUser!.id,
        username: username,
        email: email,
        phone: phone,
        password: password,
        role: _role,
        subtitle: _subtitleController.text,
      );
    } else {
      widget.controller.addUser(
        username: username,
        email: email,
        phone: phone,
        password: password,
        role: _role,
        subtitle: _subtitleController.text,
      );
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: PageFrame(
        breadcrumb: const ['Admin'],
        child: Column(
          children: [
            BackTitleRow(
              title: _isEditing ? 'Edit Pengguna' : 'Tambah Pengguna',
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _UserAvatar(role: _role, radius: 24),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text(
                            'Form data guru dan siswa',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        _PrimarySaveButton(onPressed: _save),
                      ],
                    ),
                    const SizedBox(height: 14),
                    const Divider(height: 1, color: Colors.black26),
                    const SizedBox(height: 18),
                    _UnderlinedFormField(
                      label: 'Username',
                      hintText: 'Siswa 1',
                      controller: _usernameController,
                    ),
                    const SizedBox(height: 18),
                    _UnderlinedFormField(
                      label: 'Email',
                      hintText: 'siswa@gmail.com',
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 18),
                    _UnderlinedFormField(
                      label: 'Phone',
                      hintText: '08123456789',
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 18),
                    _UnderlinedFormField(
                      label: 'Password',
                      hintText: '**************',
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          size: 18,
                          color: Colors.black54,
                        ),
                        onPressed: () {
                          setState(() => _obscurePassword = !_obscurePassword);
                        },
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Peran',
                      style: TextStyle(fontSize: 11, color: Colors.black87),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _RoleFilterChip(
                          label: 'Guru',
                          color: _adminAccentPurple,
                          isActive: _role == AdminUserRole.guru,
                          onTap: () =>
                              setState(() => _role = AdminUserRole.guru),
                        ),
                        const SizedBox(width: 10),
                        _RoleFilterChip(
                          label: 'Siswa',
                          color: _adminPrimaryBlue,
                          isActive: _role == AdminUserRole.siswa,
                          onTap: () =>
                              setState(() => _role = AdminUserRole.siswa),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    _UnderlinedFormField(
                      label: 'Kelas / Mata Pelajaran',
                      hintText: _role == AdminUserRole.guru
                          ? 'Pemrograman Web (Kelas X PPLG 1)'
                          : 'Kelas X PPLG 1',
                      controller: _subtitleController,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tab 2: Admin Kalender — kalender bulanan & agenda sekolah.
class _AdminKalenderTab extends StatelessWidget {
  final AdminController controller;
  final VoidCallback onAddEvent;

  const _AdminKalenderTab({
    required this.controller,
    required this.onAddEvent,
  });

  static const List<String> _weekdayLabels = [
    'S',
    'S',
    'R',
    'K',
    'J',
    'S',
    'M',
  ];

  void _showAgendaDetail(BuildContext context, AdminAgendaItem item) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          item.eventName ?? item.title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DetailLine(label: 'Tanggal', value: formatTanggal(item.date)),
            _DetailLine(label: 'Waktu', value: item.timeRange),
            _DetailLine(label: 'Keterangan', value: item.description),
          ],
        ),
        actions: [
          if (item.kind == AdminAgendaKind.event)
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                controller.deleteAgendaItem(item.id);
              },
              style: TextButton.styleFrom(foregroundColor: _adminBadgeRed),
              child: const Text('Hapus Event'),
            ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogContext),
            style: AppButtonStyles.softCompact,
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final days = controller.calendarGridDays;
    final agendaByDay = controller.agendaByDayInFocusedMonth;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Kalender',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
              ),
            ),
            _CompactActionButton(
              label: 'Tambah event',
              onPressed: onAddEvent,
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Divider(height: 1, color: Colors.black12),
        Row(
          children: [
            IconButton(
              onPressed: controller.previousMonth,
              tooltip: 'Bulan sebelumnya',
              icon: const Icon(Icons.chevron_left, size: 22),
            ),
            Expanded(
              child: Center(
                child: Text(
                  controller.focusedMonthYearLabel,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            IconButton(
              onPressed: controller.nextMonth,
              tooltip: 'Bulan berikutnya',
              icon: const Icon(Icons.chevron_right, size: 22),
            ),
          ],
        ),
        const Divider(height: 1, color: Colors.black12),
        const SizedBox(height: 10),
        Row(
          children: _weekdayLabels
              .map(
                (label) => Expanded(
                  child: Center(
                    child: Text(
                      label,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 8),
        for (var row = 0; row < days.length ~/ 7; row++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                for (var col = 0; col < 7; col++)
                  Expanded(
                    child: _CalendarDayCell(
                      date: days[row * 7 + col],
                      focusedMonth: controller.focusedMonth,
                      selectedDate: controller.selectedDate,
                      hasAgenda: controller.hasAgendaOnDate(
                        days[row * 7 + col],
                      ),
                      onTap: () => controller.selectDate(days[row * 7 + col]),
                    ),
                  ),
              ],
            ),
          ),
        const SizedBox(height: 16),
        const Text(
          'Agenda',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        if (agendaByDay.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Center(
              child: Text(
                'Belum ada agenda pada bulan ini',
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ),
          )
        else
          for (final entry in agendaByDay.entries) ...[
            _AgendaDayRow(
              day: entry.key,
              isSelected:
                  controller.selectedDate.year ==
                      controller.focusedMonth.year &&
                  controller.selectedDate.month ==
                      controller.focusedMonth.month &&
                  controller.selectedDate.day == entry.key,
              items: entry.value,
              onSelectDay: () => controller.selectDate(
                DateTime(
                  controller.focusedMonth.year,
                  controller.focusedMonth.month,
                  entry.key,
                ),
              ),
              onTapItem: (item) => _showAgendaDetail(context, item),
            ),
            const SizedBox(height: 14),
          ],
      ],
    );
  }
}

class _CalendarDayCell extends StatelessWidget {
  final DateTime date;
  final DateTime focusedMonth;
  final DateTime selectedDate;
  final bool hasAgenda;
  final VoidCallback onTap;

  const _CalendarDayCell({
    required this.date,
    required this.focusedMonth,
    required this.selectedDate,
    required this.hasAgenda,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = AdminController.isSameDate(date, selectedDate);
    final isCurrentMonth =
        date.year == focusedMonth.year && date.month == focusedMonth.month;
    final isSunday = date.weekday == DateTime.sunday;

    final Color textColor;
    if (isSelected) {
      textColor = Colors.white;
    } else if (!isCurrentMonth) {
      textColor = isSunday ? const Color(0x66EF4444) : Colors.black26;
    } else if (isSunday) {
      textColor = _adminBadgeRed;
    } else {
      textColor = Colors.black87;
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected ? _adminPrimaryBlue : Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: Text(
              '${date.day}',
              style: TextStyle(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: textColor,
              ),
            ),
          ),
          const SizedBox(height: 2),
          SizedBox(
            height: 4,
            child: hasAgenda
                ? Container(
                    width: 4,
                    height: 4,
                    decoration: BoxDecoration(
                      color: isSelected ? _adminPrimaryBlue : Colors.black38,
                      shape: BoxShape.circle,
                    ),
                  )
                : null,
          ),
        ],
      ),
    );
  }
}

class _AgendaDayRow extends StatelessWidget {
  final int day;
  final bool isSelected;
  final List<AdminAgendaItem> items;
  final VoidCallback onSelectDay;
  final ValueChanged<AdminAgendaItem> onTapItem;

  const _AgendaDayRow({
    required this.day,
    required this.isSelected,
    required this.items,
    required this.onSelectDay,
    required this.onTapItem,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onSelectDay,
          child: Container(
            width: 32,
            height: 32,
            margin: const EdgeInsets.only(top: 6),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected ? _adminPrimaryBlue : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '$day',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : Colors.black87,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            child: Row(
              children: [
                for (var i = 0; i < items.length; i++) ...[
                  if (i > 0) const SizedBox(width: 10),
                  _AgendaCard(
                    item: items[i],
                    onTap: () => onTapItem(items[i]),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _AgendaCard extends StatelessWidget {
  final AdminAgendaItem item;
  final VoidCallback onTap;

  const _AgendaCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: _AdminSurfaceCard(
        width: 172,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 6),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 88),
                  child: Text(
                    item.timeRange,
                    style: const TextStyle(fontSize: 10, color: Colors.black87),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.right,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              item.description,
              style: const TextStyle(fontSize: 11, color: Colors.black87),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

/// Halaman form Tambah Event Kalender.
class _AdminEventFormPage extends StatefulWidget {
  final AdminController controller;

  const _AdminEventFormPage({required this.controller});

  @override
  State<_AdminEventFormPage> createState() => _AdminEventFormPageState();
}

class _AdminEventFormPageState extends State<_AdminEventFormPage> {
  final _nameController = TextEditingController();
  final _timeController = TextEditingController();
  final _descriptionController = TextEditingController();
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.controller.selectedDate;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _timeController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  void _save() {
    final name = _nameController.text.trim();
    final time = _timeController.text.trim();
    final description = _descriptionController.text.trim();

    if (name.isEmpty || time.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Nama Event dan Waktu wajib diisi.'),
          ),
        );
      return;
    }

    widget.controller.addEvent(
      date: _selectedDate,
      name: name,
      timeRange: time,
      description: description,
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: PageFrame(
        breadcrumb: const ['Admin'],
        child: Column(
          children: [
            const BackTitleRow(title: 'Tambah Event Kalender'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            formatTanggal(_selectedDate),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        OutlinedButton(
                          onPressed: _pickDate,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.black,
                            backgroundColor: Colors.white,
                            side: const BorderSide(color: Colors.black45),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            minimumSize: const Size(0, 34),
                          ),
                          child: const Text(
                            'Pilih tanggal',
                            style: TextStyle(fontSize: 11),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Divider(height: 1, color: Colors.black26),
                    const SizedBox(height: 18),
                    _UnderlinedFormField(
                      label: 'Nama Event',
                      hintText: 'Pengajian',
                      controller: _nameController,
                    ),
                    const SizedBox(height: 18),
                    _UnderlinedFormField(
                      label: 'Waktu',
                      hintText: '08.00 - 10.00',
                      controller: _timeController,
                    ),
                    const SizedBox(height: 18),
                    _UnderlinedFormField(
                      label: 'Keterangan',
                      hintText: 'Pengajian di SMK 2',
                      controller: _descriptionController,
                    ),
                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment.centerRight,
                      child: _PrimarySaveButton(onPressed: _save),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AdminSurfaceCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double? width;

  const _AdminSurfaceCard({
    required this.child,
    required this.padding,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE0E0E0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _ColorBadge extends StatelessWidget {
  final String text;
  final Color color;

  const _ColorBadge({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _RoleFilterRow extends StatelessWidget {
  final bool showGuru;
  final bool showSiswa;
  final ValueChanged<AdminUserRole> onToggle;

  const _RoleFilterRow({
    required this.showGuru,
    required this.showSiswa,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _RoleFilterChip(
          label: 'Guru',
          color: _adminAccentPurple,
          isActive: showGuru,
          onTap: () => onToggle(AdminUserRole.guru),
        ),
        const SizedBox(width: 8),
        _RoleFilterChip(
          label: 'Siswa',
          color: _adminPrimaryBlue,
          isActive: showSiswa,
          onTap: () => onToggle(AdminUserRole.siswa),
        ),
      ],
    );
  }
}

class _RoleFilterChip extends StatelessWidget {
  final String label;
  final Color color;
  final bool isActive;
  final VoidCallback onTap;

  const _RoleFilterChip({
    required this.label,
    required this.color,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: isActive ? color : Colors.white,
        foregroundColor: isActive ? Colors.white : color,
        elevation: isActive ? 2 : 0,
        side: isActive ? BorderSide.none : BorderSide(color: color),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        minimumSize: const Size(0, 30),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _UserAvatar extends StatelessWidget {
  final AdminUserRole role;
  final double radius;

  const _UserAvatar({required this.role, required this.radius});

  @override
  Widget build(BuildContext context) {
    final color =
        role == AdminUserRole.guru ? _adminPrimaryBlue : _adminAccentPurple;

    return CircleAvatar(
      radius: radius,
      backgroundColor: color,
      child: Icon(
        Icons.person_outline,
        color: Colors.white,
        size: radius * 1.05,
      ),
    );
  }
}

class _CompactActionButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const _CompactActionButton({
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.add_box_outlined, size: 16),
      label: Text(label, style: const TextStyle(fontSize: 11)),
      style: AppButtonStyles.softCompact,
    );
  }
}

class _PrimarySaveButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _PrimarySaveButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: _adminPrimaryBlue,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        minimumSize: const Size(0, 32),
      ),
      child: const Text(
        'Simpan',
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
      ),
    );
  }
}

class _UnderlinedFormField extends StatelessWidget {
  final String label;
  final String hintText;
  final TextEditingController controller;
  final bool obscureText;
  final TextInputType keyboardType;
  final Widget? suffixIcon;

  const _UnderlinedFormField({
    required this.label,
    required this.hintText,
    required this.controller,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: Colors.black87),
        ),
        TextField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          style: const TextStyle(fontSize: 13, color: Colors.black),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: const TextStyle(fontSize: 13, color: Colors.black38),
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(vertical: 8),
            suffixIcon: suffixIcon,
            suffixIconConstraints: const BoxConstraints(
              minWidth: 28,
              minHeight: 28,
            ),
            enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.black26),
            ),
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: _adminPrimaryBlue),
            ),
          ),
        ),
      ],
    );
  }
}

class _DetailLine extends StatelessWidget {
  final String label;
  final String value;

  const _DetailLine({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 12, color: Colors.black87),
          children: [
            TextSpan(
              text: '$label: ',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}
