import 'package:flutter/material.dart';

void main() {
  runApp(const FlutterTripsApp());
}

class FlutterTripsApp extends StatelessWidget {
  const FlutterTripsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FlutterTrips',

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
        ),
      ),

      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          brightness: Brightness.dark,
        ),
      ),

      themeMode: ThemeMode.system,

      home: const TelaDestinos(),
    );
  }
}

class TelaDestinos extends StatelessWidget {
  const TelaDestinos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("FlutterTrips"),
        centerTitle: true,
      ),

      body: ListView(
        children: const [

          TravelCard(
            cidade: "Fortaleza",
            pais: "Ceará",
            descricao:
                "Fortaleza é famosa por suas praias, clima quente e vida noturna animada.",
            imagem: "assets/images/fortaleza.jpg",
          ),

          TravelCard(
            cidade: "Santiago",
            pais: "Chile",
            descricao:
                "Santiago é cercada pela Cordilheira dos Andes e mistura modernidade com tradição.",
            imagem: "assets/images/santiago.jpg",
          ),

          TravelCard(
            cidade: "Miami",
            pais: "Florida",
            descricao:
                "Miami é conhecida por suas praias, cultura vibrante e arquitetura Art Déco.",
            imagem: "assets/images/miami.jpg",
          ),
        ],
      ),
    );
  }
}

class TravelCard extends StatefulWidget {

  final String cidade;
  final String pais;
  final String descricao;
  final String imagem;

  const TravelCard({
    super.key,
    required this.cidade,
    required this.pais,
    required this.descricao,
    required this.imagem,
  });

  @override
  State<TravelCard> createState() => _TravelCardState();
}

class _TravelCardState extends State<TravelCard> {

  bool isFavorito = false;
  bool jaVisitou = false;

  @override
  Widget build(BuildContext context) {

    return LayoutBuilder(
      builder: (context, constraints) {

        if (constraints.maxWidth < 600) {
          return buildMobileLayout(context);
        } else {
          return buildTabletLayout(context);
        }

      },
    );
  }

  Widget buildMobileLayout(BuildContext context) {

    return Container(
      margin: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            blurRadius: 8,
            color: Colors.black26,
            offset: Offset(0,4),
          )
        ],
      ),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),

        child: Stack(
          children: [

            Image.asset(
              widget.imagem,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            Positioned(
              top: 10,
              right: 10,
              child: IconButton(
                iconSize: 32,
                icon: Icon(
                  isFavorito ? Icons.favorite : Icons.favorite_border,
                  color: isFavorito ? Colors.red : Colors.white,
                ),
                onPressed: () {
                  setState(() {
                    isFavorito = !isFavorito;
                  });
                },
              ),
            ),

            Positioned(
              bottom: 0,
              left: 0,
              right: 0,

              child: Container(
                padding: const EdgeInsets.all(12),
                color: Colors.black54,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      "${widget.cidade}, ${widget.pais}",
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      widget.descricao,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: [

                        const Text(
                          "Já visitei",
                          style: TextStyle(color: Colors.white),
                        ),

                        const Spacer(),

                        Switch.adaptive(
                          value: jaVisitou,
                          onChanged: (valor) {
                            setState(() {
                              jaVisitou = valor;
                            });
                          },
                        )
                      ],
                    )
                  ],
                ),
              ),
            )

          ],
        ),
      ),
    );
  }

  Widget buildTabletLayout(BuildContext context) {

    return Container(
      margin: const EdgeInsets.all(16),
      height: 220,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            blurRadius: 8,
            color: Colors.black26,
            offset: Offset(0,4),
          )
        ],
      ),

      child: Row(
        children: [

          ClipRRect(
            borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
            child: Image.asset(
              widget.imagem,
              width: 250,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Row(
                    children: [

                      Expanded(
                        child: Text(
                          "${widget.cidade}, ${widget.pais}",
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall!
                              .copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),

                      IconButton(
                        iconSize: 32,
                        icon: Icon(
                          isFavorito ? Icons.favorite : Icons.favorite_border,
                          color: isFavorito ? Colors.red : Colors.grey,
                        ),
                        onPressed: () {
                          setState(() {
                            isFavorito = !isFavorito;
                          });
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Text(
                    widget.descricao,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const Spacer(),

                  Row(
                    children: [

                      const Text("Já visitei este destino"),

                      const Spacer(),

                      Switch.adaptive(
                        value: jaVisitou,
                        onChanged: (valor) {
                          setState(() {
                            jaVisitou = valor;
                          });
                        },
                      )
                    ],
                  )
                ],
              ),
            ),
          )

        ],
      ),
    );
  }
}