import 'package:flutter/material.dart';
import 'package:smooth_onboarding/smooth_onboarding.dart';

class OnboardingShowcase extends StatefulWidget {
  const OnboardingShowcase({super.key});

  @override
  State<OnboardingShowcase> createState() => _OnboardingShowcaseState();
}

class _OnboardingShowcaseState extends State<OnboardingShowcase> {
  int _reloadToken = 0;

  Future<void> _resetOnboarding() async {
    await OnboardingStorage.reset();
    if (!mounted) {
      return;
    }

    setState(() {
      _reloadToken++;
    });
  }

  Future<void> _showMessage(String message) async {
    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingGate(
      reloadTrigger: _reloadToken,
      pages: <OnboardingPage>[
        const OnboardingPage(
          title: 'Ti dimentichi pagamenti o scadenze?',
          body: _SimpleBody(
            'Bollette, documenti, rate e abbonamenti: tutto sotto controllo in automatico.',
          ),
        ),
        const OnboardingPage(
          title: 'Gestisci tutto in un unico posto',
          body: _SimpleBody(
            'Pagamenti, abbonamenti, documenti e promemoria personalizzati in un solo flusso.',
          ),
        ),
        const OnboardingPage(
          title: 'Proviamo subito',
          body: _SimpleBody(
            'Crea subito una scadenza guidata: "Bolletta luce" con reminder automatico.',
          ),
          buttonLabel: 'Crea la prima scadenza',
        ),
        OnboardingPage(
          title: 'Salva tutto in sicurezza',
          body: const _SimpleBody(
            'Accedi per sincronizzare su tutti i dispositivi.',
          ),
          buttonLabel: 'Continua con Google',
          secondaryButtonLabel: 'Salta',
          onPrimaryPressed: () async {
            await _showMessage('Collega qui la tua Google Auth reale.');
          },
        ),
        OnboardingPage(
          title: 'Porta il controllo al livello successivo',
          body: const _SimpleBody(
            'Hai gia creato la tua prima scadenza. Prova gratis 7 giorni per sbloccare tutto.',
          ),
          buttonLabel: 'Prova gratis 7 giorni',
          secondaryButtonLabel: 'Salta',
          onPrimaryPressed: () async {
            await _showMessage('Collega qui il tuo flow paywall reale.');
          },
        ),
      ],
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Onboarding Component',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Funnel conversion-first con CTA login/paywall e bottone secondario "Salta".',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _resetOnboarding,
              icon: const Icon(Icons.replay_rounded),
              label: const Text('Rivedi Onboarding'),
            ),
            const SizedBox(height: 16),
            Text(
              'Apri la tab Onboarding e scorri il flusso completo. Il bottone primario include feedback aptico.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _SimpleBody extends StatelessWidget {
  const _SimpleBody(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text);
  }
}
