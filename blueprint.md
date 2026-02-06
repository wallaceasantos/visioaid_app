# VisioAid App Blueprint

## Visão Geral

O VisioAid é um aplicativo móvel Flutter 100% offline, projetado para auxiliar pessoas com deficiência visual na identificação de objetos em banheiros. Utilizando a câmera do dispositivo, o aplicativo oferece feedback auditivo em tempo real, garantindo privacidade e funcionamento sem a necessidade de uma conexão com a internet. A interface foi construída seguindo as diretrizes de acessibilidade (WCAG 2.1 AA) para garantir uma experiência de usuário inclusiva.

## Design e Estilo

- **Paleta de Cores:**
  - Fundo: `#000000` (Preto)
  - Texto: `#FFFFFF` (Branco)
  - Destaque: `#6366F1` (Índigo)
- **Tipografia:**
  - Fonte: Roboto
  - Tamanho Mínimo: 24pt
- **Layout:**
  - Espaçamento amplo entre os elementos para facilitar a interação.
  - Botões com dimensões mínimas de 80x80 pixels.
- **Animações:**
  - Evitar animações complexas que possam interferir em leitores de tela como TalkBack e VoiceOver.

## Recursos e Funcionalidades

### Tela 1: Onboarding por Voz
- **Fundo:** Preto sólido.
- **Áudio Automático:** Ao iniciar o aplicativo pela primeira vez, uma mensagem de áudio guiará o usuário.
- **Interação:** Um único botão em tela cheia para iniciar o processo de cadastro por voz.
- **Autenticação:** O usuário poderá definir um nome e uma senha através de comandos de voz.

### Tela 2: Detecção de Objetos
- **Câmera:** A câmera traseira fica ativa em segundo plano.
- **Interação por Gestos:** Um toque duplo na tela captura uma imagem para análise.
- **Feedback Tátil:** O dispositivo vibra ao detectar o toque.
- **Processamento Offline:** Um modelo TensorFlow Lite, embarcado no aplicativo, processa a imagem localmente.
- **Feedback Auditivo:** O resultado da identificação é comunicado ao usuário por meio de Text-to-Speech (TTS).

### Tela 3: Configurações por Voz
- **Ajuste de Velocidade da Fala:** Um controle deslizante permite ao usuário ajustar a velocidade da narração (de 0.5x a 2.0x).
- **Teste de Voz:** Um botão para reproduzir uma frase de exemplo, permitindo ao usuário testar as configurações de áudio.
- **Modo Crítico:** Uma opção para notificar apenas sobre objetos essenciais (vaso sanitário, pia, chuveiro).

## Plano de Implementação

1. **Estrutura do Projeto:**
   - Configurar o ambiente de desenvolvimento Flutter.
   - Adicionar as dependências necessárias: `camera`, `flutter_tts`, `tflite_flutter`, `shared_preferences` e `vibration`.
2. **Desenvolvimento das Telas:**
   - Implementar a tela de Onboarding, garantindo a captura de áudio e a navegação inicial.
   - Construir a tela de Detecção, integrando a câmera e o feedback tátil e sonoro.
   - Desenvolver a tela de Configurações, com todos os controles acessíveis por voz.
3. **Integração do Modelo de IA:**
   - Carregar e configurar o modelo TensorFlow Lite nos assets do projeto.
   - Criar a lógica para processar os frames da câmera e obter as predições.
4. **Testes e Validação:**
   - Realizar testes de usabilidade com foco em acessibilidade.
   - Garantir a compatibilidade total com TalkBack e VoiceOver.
   - Validar o funcionamento offline de todas as funcionalidades.
5. **Finalização:**
   - Polir a interface e a experiência do usuário.
   - Preparar o aplicativo para a distribuição.
