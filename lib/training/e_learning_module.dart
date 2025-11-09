import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/services.dart';

class ELearningModulePage extends StatefulWidget {
  final Training training;
  
  const ELearningModulePage({super.key, required this.training});
  
  static const routeName = '/e-learning';

  @override
  State<ELearningModulePage> createState() => _ELearningModulePageState();
}

class _ELearningModulePageState extends State<ELearningModulePage> {
  List<ELearningModule> _modules = [];
  int _currentModuleIndex = 0;
  double _overallProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _loadModules();
  }

  void _loadModules() {
    // In real app, load modules from backend based on training
    setState(() {
      _modules = MockServices.getELearningModules(widget.training.id);
      _calculateProgress();
    });
  }

  void _calculateProgress() {
    if (_modules.isEmpty) {
      _overallProgress = 0.0;
      return;
    }
    final completedCount = _modules.where((m) => m.isCompleted).length;
    _overallProgress = (completedCount / _modules.length) * 100;
  }

  void _markModuleComplete(int index) {
    setState(() {
      _modules[index] = ELearningModule(
        id: _modules[index].id,
        title: _modules[index].title,
        description: _modules[index].description,
        content: _modules[index].content,
        duration: _modules[index].duration,
        level: _modules[index].level,
        resources: _modules[index].resources,
        isCompleted: true,
      );
      _calculateProgress();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('E-Learning: ${widget.training.title}'),
      ),
      body: _modules.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.school_outlined, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'Modul belum tersedia',
                    style: TextStyle(color: Colors.grey[600], fontSize: 16),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                // Progress Bar
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFA8E6CF).withValues(alpha: 0.1),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Progress Pembelajaran',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '${_overallProgress.toStringAsFixed(0)}%',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: _overallProgress / 100,
                        backgroundColor: Colors.grey[300],
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFA8E6CF)),
                      ),
                    ],
                  ),
                ),
                // Module List
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _modules.length,
                    itemBuilder: (context, index) {
                      final module = _modules[index];
                      return _buildModuleCard(module, index);
                    },
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildModuleCard(ELearningModule module, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          _showModuleContent(module, index);
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: module.isCompleted
                      ? Colors.green.withValues(alpha: 0.2)
                      : const Color(0xFFA8E6CF).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  module.isCompleted ? Icons.check_circle : Icons.play_circle_fill,
                  color: module.isCompleted ? Colors.green : const Color(0xFF00796B),
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Modul ${index + 1}: ${module.title}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        if (module.isCompleted)
                          const Icon(Icons.check, color: Colors.green, size: 20),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      module.description,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.schedule, size: 14, color: Colors.grey[600]),
                        const SizedBox(width: 4),
                        Text(
                          module.duration,
                          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                        ),
                        const SizedBox(width: 16),
                        Icon(Icons.star, size: 14, color: Colors.grey[600]),
                        const SizedBox(width: 4),
                        Text(
                          module.level,
                          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showModuleContent(ELearningModule module, int index) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.9,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) => SingleChildScrollView(
          controller: scrollController,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        module.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  module.description,
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
                const Divider(),
                const SizedBox(height: 16),
                const Text(
                  'Konten Pembelajaran',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    module.content,
                    style: const TextStyle(fontSize: 14, height: 1.5),
                  ),
                ),
                if (module.resources != null && module.resources!.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  const Text(
                    'Resources Tambahan',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...module.resources!.map((resource) {
                    return ListTile(
                      leading: const Icon(Icons.link),
                      title: Text(resource),
                      trailing: const Icon(Icons.open_in_new),
                      onTap: () {
                        // TODO: Open resource
                      },
                    );
                  }),
                ],
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      _markModuleComplete(index);
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Modul selesai dipelajari'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFA8E6CF),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      module.isCompleted ? 'Modul Selesai' : 'Tandai Selesai',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


