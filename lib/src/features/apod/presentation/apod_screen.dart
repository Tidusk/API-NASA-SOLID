import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/src/features/apod/presentation/apod_provider.dart';
import 'package:intl/intl.dart';
import 'package:myapp/src/features/apod/presentation/full_screen_image_viewer.dart';
import 'package:url_launcher/url_launcher.dart';

class ApodScreen extends StatefulWidget {
  const ApodScreen({super.key});

  @override
  State<ApodScreen> createState() => _ApodScreenState();
}

class _ApodScreenState extends State<ApodScreen> {
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ApodProvider>(context, listen: false).fetchApod();
    });
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(1995, 6, 16), // First APOD available date
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Theme.of(
                context,
              ).colorScheme.primary, // Cor primária do tema
              onPrimary: Theme.of(
                context,
              ).colorScheme.onPrimary, // Cor do texto na primária
              onSurface: Theme.of(
                context,
              ).colorScheme.onSurface, // Cor do texto na superfície
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(
                  context,
                ).colorScheme.primary, // Cor dos botões de texto
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
      final formattedDate = DateFormat('yyyy-MM-dd').format(_selectedDate);
      if (!mounted) return;
      Provider.of<ApodProvider>(
        context,
        listen: false,
      ).fetchApod(date: formattedDate);
    }
  }

  void _openFullScreenImage(String imageUrl) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            FullScreenImageViewer(imageUrl: imageUrl, tag: imageUrl),
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Não foi possível abrir o link: $url')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NASA APOD'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: _selectDate,
            tooltip: 'Selecionar Data',
          ),
        ],
      ),
      body: Consumer<ApodProvider>(
        builder: (context, apodProvider, child) {
          if (apodProvider.state == ApodState.loading) {
            return const Center(child: CircularProgressIndicator());
          } else if (apodProvider.state == ApodState.error) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Erro ao carregar APOD: ${apodProvider.errorMessage}. Tente novamente mais tarde.',
                  textAlign: TextAlign.center,
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium!.copyWith(color: Colors.redAccent),
                ),
              ),
            );
          } else if (apodProvider.state == ApodState.loaded &&
              apodProvider.apod != null) {
            final apod = apodProvider.apod!;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    apod.title,
                    style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    'Data: ${apod.date}',
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  Semantics(
                    label: apod.mediaType == 'image'
                        ? 'Imagem astronômica do dia: ${apod.title}'
                        : 'Vídeo astronômico do dia: ${apod.title}',
                    child: apod.mediaType == 'image'
                        ? GestureDetector(
                            onTap: () => _openFullScreenImage(apod.url),
                            child: Hero(
                              tag: apod.url,
                              child: Image.network(
                                apod.url,
                                fit: BoxFit.cover,
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return Center(
                                        child: CircularProgressIndicator(
                                          value:
                                              loadingProgress
                                                      .expectedTotalBytes !=
                                                  null
                                              ? loadingProgress
                                                        .cumulativeBytesLoaded /
                                                    loadingProgress
                                                        .expectedTotalBytes!
                                              : null,
                                        ),
                                      );
                                    },
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    alignment: Alignment.center,
                                    height: 200,
                                    color: Colors.grey[300],
                                    child: const Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.broken_image,
                                          color: Colors.grey,
                                          size: 50,
                                        ),
                                        Text(
                                          'Não foi possível carregar a imagem',
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          )
                        : Container(
                            height: 200,
                            color: Colors.grey[800],
                            alignment: Alignment.center,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.videocam,
                                  color: Colors.white,
                                  size: 50,
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  'Conteúdo de vídeo não suportado nesta visualização.\nURL: ${apod.url}',
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.bodyLarge!
                                      .copyWith(color: Colors.white),
                                ),
                                TextButton(
                                  onPressed: () => _launchUrl(apod.url),
                                  child: Text(
                                    'Abrir no navegador',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium!
                                        .copyWith(color: Colors.blueAccent),
                                  ),
                                ),
                              ],
                            ),
                          ),
                  ),
                  const SizedBox(height: 16.0),
                  Text(
                    apod.explanation,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            );
          } else {
            return const Center(
              child: Text(
                'Nenhum APOD disponível. Selecione uma data ou tente novamente.',
              ),
            );
          }
        },
      ),
    );
  }
}
