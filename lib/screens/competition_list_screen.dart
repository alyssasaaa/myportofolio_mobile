import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/competition.dart';
import '../services/api_client.dart';

class CompetitionListPage extends StatefulWidget {
  const CompetitionListPage({super.key});
  @override
  State<CompetitionListPage> createState() => _CompetitionListPageState();
}

class _CompetitionListPageState extends State<CompetitionListPage> {
  late Future<List<Competition>> competitions;

  @override
  void initState() {
    super.initState();
    competitions = context.read<ApiClient>().getCompetitions();
  }

  Future<void> reload() async {
    final next = context.read<ApiClient>().getCompetitions();
    setState(() => competitions = next);
    try {
      await next;
    } catch (_) {
      // FutureBuilder displays the retry action.
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Competitions')),
    body: FutureBuilder<List<Competition>>(
      future: competitions,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Could not load competitions.'),
                TextButton(onPressed: reload, child: const Text('Retry')),
              ],
            ),
          );
        }
        final items = snapshot.requireData;
        return RefreshIndicator(
          onRefresh: reload,
          child: items.isEmpty
              ? ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: const [
                    Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(child: Text('No competitions found.')),
                    ),
                  ],
                )
              : ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: items.length,
                  itemBuilder: (context, i) {
                    final item = items[i];
                    return ListTile(
                      title: Text(item.title),
                      subtitle: Text(
                        '${item.achievement} · ${item.description}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CompetitionDetailPage(item),
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    ),
  );
}

class CompetitionDetailPage extends StatelessWidget {
  const CompetitionDetailPage(this.item, {super.key});
  final Competition item;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (item.projectImageUrl.isNotEmpty)
            Image.network(
              item.projectImageUrl,
              height: 200,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) =>
                  const Text('Competition image unavailable'),
            ),
          Text(item.description, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 16),

          Text('Organizer: ${item.organizer}'),
          Text('Competition type: ${item.competitionType}'),
          Text('Competition date: ${item.competitionDate}'),
          Text('Participation: ${item.participationType}'),
          Text('Achievement: ${item.achievement}'),

          if (item.projectUrl.isNotEmpty)
            Text('Project URL: ${item.projectUrl}'),

          Text('Stars: ${item.starCount}'),
          Text('Id: ${item.id}'),
          Text('Created At: ${item.createdAt}'),
          Text('Is Starred ${item.isStarred}'),

          if (item.starredByNames.isNotEmpty)
            Text('Starred by: ${item.starredByNames}'),
        ],
      ),
    );
  }
}
