import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // État de connexion simulé
  bool _isLoggedIn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon Profil'),
      ),
      body: _isLoggedIn ? _buildProfileContent() : _buildLoginContent(),
    );
  }

  Widget _buildProfileContent() {
    return ListView(
      padding: const EdgeInsets.all(AppTheme.spacing),
      children: [
        // En-tête du profil
        _buildProfileHeader(),
        
        const SizedBox(height: AppTheme.spacing),
        
        // Carte de commandes récentes
        _buildSectionCard(
          'Mes commandes récentes',
          [
            _buildOrderItem('CMD-001', 'En cours', '03/09/2025'),
            _buildOrderItem('CMD-002', 'Livré', '25/08/2025'),
          ],
          onViewAll: () {
            // TODO: Navigation vers la page des commandes
          },
        ),
        
        const SizedBox(height: AppTheme.spacing),
        
        // Adresses
        _buildSectionCard(
          'Mes adresses',
          [
            _buildAddressItem('Domicile', 'Quartier Kaloum, Conakry'),
            _buildAddressItem('Bureau', 'Quartier Almamya, Conakry'),
          ],
          onViewAll: () {
            // TODO: Navigation vers la page des adresses
          },
        ),
        
        const SizedBox(height: AppTheme.spacing),
        
        // Paramètres
        _buildSettingsSection(),
        
        const SizedBox(height: AppTheme.spacing),
        
        // Bouton de déconnexion
        ElevatedButton.icon(
          onPressed: () {
            setState(() {
              _isLoggedIn = false;
            });
          },
          icon: const Icon(Icons.logout),
          label: const Text('Se déconnecter'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildProfileHeader() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacing),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                  'https://via.placeholder.com/150?text=User'),
            ),
            const SizedBox(height: 16),
            const Text(
              'John Doe',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'john.doe@example.com',
              style: TextStyle(
                color: AppTheme.secondaryTextColor,
              ),
            ),
            const SizedBox(height: 8),
            const Text('+224 611270202'),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () {
                // TODO: Navigation vers l'édition du profil
              },
              child: const Text('Modifier le profil'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard(String title, List<Widget> items,
      {VoidCallback? onViewAll}) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacing),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (onViewAll != null)
                  TextButton(
                    onPressed: onViewAll,
                    child: const Text('Voir tout'),
                  ),
              ],
            ),
            const Divider(),
            ...items,
          ],
        ),
      ),
    );
  }

  Widget _buildOrderItem(String id, String status, String date) {
    Color statusColor = AppTheme.primaryColor;
    if (status == 'En cours') {
      statusColor = Colors.orange;
    } else if (status == 'Livré') {
      statusColor = AppTheme.successColor;
    } else if (status == 'Annulé') {
      statusColor = AppTheme.errorColor;
    }

    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        'Commande $id',
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text('Passée le $date'),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: statusColor,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.chevron_right),
        ],
      ),
      onTap: () {
        // TODO: Navigation vers le détail de la commande
      },
    );
  }

  Widget _buildAddressItem(String name, String address) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.location_on),
      title: Text(name),
      subtitle: Text(address),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.edit, size: 20),
            onPressed: () {
              // TODO: Modifier l'adresse
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, size: 20),
            onPressed: () {
              // TODO: Supprimer l'adresse
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection() {
    return Card(
      elevation: 2,
      child: Column(
        children: [
          _buildSettingsItem(
            'Notifications',
            'Gérer vos préférences de notifications',
            Icons.notifications_outlined,
            () {
              // TODO: Navigation vers les paramètres de notifications
            },
          ),
          const Divider(height: 1),
          _buildSettingsItem(
            'Sécurité',
            'Mot de passe et authentification',
            Icons.security,
            () {
              // TODO: Navigation vers les paramètres de sécurité
            },
          ),
          const Divider(height: 1),
          _buildSettingsItem(
            'Langue',
            'Français',
            Icons.language,
            () {
              // TODO: Navigation vers les paramètres de langue
            },
          ),
          const Divider(height: 1),
          _buildSettingsItem(
            'À propos',
            'Informations sur l\'application',
            Icons.info_outline,
            () {
              // TODO: Navigation vers la page À propos
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsItem(
      String title, String subtitle, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  Widget _buildLoginContent() {
    return Padding(
      padding: const EdgeInsets.all(AppTheme.spacing),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.account_circle,
            size: 100,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 24),
          const Text(
            'Connectez-vous pour accéder à votre compte',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const Text(
            'Suivez vos commandes, gérez vos informations personnelles et découvrez des recommandations personnalisées.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _isLoggedIn = true;
              });
            },
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
            ),
            child: const Text(
              'Se connecter',
              style: TextStyle(fontSize: 16),
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () {
              // TODO: Navigation vers l'inscription
            },
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
            ),
            child: const Text(
              'Créer un compte',
              style: TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
