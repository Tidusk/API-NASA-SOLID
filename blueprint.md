# Visão Geral do Projeto

Este documento descreve a arquitetura e o plano de implementação para um aplicativo Flutter que exibe a "Imagem Astronômica do Dia" (APOD) da API da NASA. O aplicativo permite que os usuários visualizem a imagem do dia, leiam sua descrição e selecionem outras datas para explorar imagens passadas.

## Arquitetura e Design

O aplicativo segue uma arquitetura limpa e em camadas para garantir a separação de responsabilidades, testabilidade e manutenibilidade, aderindo aos princípios SOLID.

1.  **Camada de Dados**:
    *   **Fonte de Dados Remota (`NasaService`)**: Responsável por fazer as chamadas HTTP para a API da NASA, utilizando a chave API fornecida e gerenciando as respostas.
    *   **Repositório (Implícito via `IApodService`)**: A interface `IApodService` atua como uma abstração do serviço de dados, fornecendo uma interface limpa para a camada de domínio.

2.  **Camada de Domínio**:
    *   **Modelo (`Apod`)**: Classe Dart que representa os dados da APOD (título, explicação, URL, tipo de mídia, data). Inclui um construtor `fromJson` para fácil desserialização.
    *   **Interface de Serviço (`IApodService`)**: Define o contrato para a obtenção de dados do APOD, permitindo a substituição da implementação sem afetar as camadas dependentes.

3.  **Camada de Apresentação**:
    *   **UI (`ApodScreen`)**: Componentes Flutter responsáveis pela renderização da interface do usuário, exibindo a imagem/vídeo, título, data e explicação. Inclui funcionalidade para visualização de imagem em tela cheia.
    *   **Gerenciamento de Estado (`ApodProvider`)**: Utiliza `ChangeNotifier` com `Provider` para gerenciar o estado da aplicação (inicial, carregando, carregado, erro), o objeto `Apod` e mensagens de erro. Injeta `IApodService` para buscar dados.

## Funcionalidades Implementadas

*   **Tela Principal (`ApodScreen`)**:
    *   Exibe a imagem ou vídeo do APOD do dia, junto com seu título, data e explicação.
    *   **Seletor de Datas**: Um botão de calendário na `AppBar` permite aos usuários selecionar datas passadas para buscar APODs específicos, utilizando um `DatePicker` tematizado.
    *   **Indicadores de Carregamento**: Exibe um `CircularProgressIndicator` enquanto os dados estão sendo carregados.
    *   **Tratamento de Erros**: Apresenta mensagens de erro claras e informativas em caso de falha no carregamento dos dados ou da imagem.
    *   **Visualização de Imagem em Tela Cheia**: Ao tocar na imagem APOD, ela é aberta em uma nova tela (`FullScreenImageViewer`) com uma animação `Hero` para uma transição suave. Inclui tratamento de carregamento e erro para a imagem em tela cheia.
    *   **Placeholder de Vídeo**: Para conteúdo de vídeo, exibe um placeholder com um ícone de vídeo, uma mensagem indicando que o vídeo não é suportado na visualização e um botão (com `TODO`) para abrir a URL em um navegador externo.

## Estilo e Design Visual

O aplicativo possui um design moderno com tema espacial, priorizando a experiência do usuário e a acessibilidade.

*   **Paleta de Cores**: Definida em `main.dart` usando `ColorScheme.fromSeed` com `Colors.deepPurple` como cor primária, garantindo um esquema de cores harmonioso para temas claro e escuro.
*   **Tipografia**: Utiliza a biblioteca `google_fonts` (`Oswald`, `Roboto`, `Open Sans`) para fontes limpas e modernas, aplicadas consistentemente através de um `TextTheme` global.
*   **Layout**: Um layout limpo e espaçoso para focar na imagem e no conteúdo, com `SingleChildScrollView` para garantir que o conteúdo seja rolável em telas menores.
*   **Tematização de Componentes**: `AppBarTheme` e `ElevatedButtonThemeData` são configurados globalmente em `main.dart` para garantir consistência visual. O `DatePicker` também foi tematizado para seguir o `ColorScheme` do aplicativo.
*   **Acessibilidade (A11Y)**: O widget `Semantics` foi adicionado à imagem/vídeo do APOD para fornecer descrições ricas para leitores de tela, melhorando a experiência para usuários com deficiência visual.

## Plano de Implementação (Concluído)

1.  **Configuração do Projeto**: Dependências `http`, `provider`, `google_fonts` e `intl` adicionadas no `pubspec.yaml`.
2.  **Estrutura de Arquivos**: Diretórios `lib/src/features/apod` com subdiretórios `data`, `domain` e `presentation` criados.
3.  **Camada de Dados e Domínio**:
    *   Modelo `Apod` em `lib/src/features/apod/domain/apod.dart` implementado.
    *   Interface `IApodService` em `lib/src/features/apod/domain/i_apod_service.dart` definida.
    *   Implementação `NasaService` em `lib/src/features/apod/data/nasa_service.dart` criada para buscar dados da API da NASA.
4.  **Camada de Apresentação**:
    *   `ApodProvider` em `lib/src/features/apod/presentation/apod_provider.dart` criado para gerenciar o estado.
    *   `ApodScreen` em `lib/src/features/apod/presentation/apod_screen.dart` desenvolvida com UI, seletor de datas, tratamento de carregamento/erro, e integração com `FullScreenImageViewer`.
    *   `FullScreenImageViewer` em `lib/src/features/apod/presentation/full_screen_image_viewer.dart` criado para visualização de imagem em tela cheia.
5.  **Finalização**: `main.dart` configurado para usar o `Provider` e definir o tema completo da aplicação (claro e escuro) com `google_fonts` e tematização do `DatePicker`.

## Atualizações e Correções Recentes

*   **Correção de Erro em `lib/src/features/apod/presentation/full_screen_image_viewer.dart`**:
    *   O problema `undefined_getter` relacionado ao cálculo do `value` do `CircularProgressIndicator` foi revisado. A análise posterior revelou que o código já estava correto, sugerindo que o erro anterior pode ter sido um falso positivo ou uma ocorrência transitória.
*   **Correção de Advertência em `lib/src/features/apod/presentation/apod_screen.dart`**:
    *   A advertência `use_build_context_synchronously` no método `_selectDate` foi resolvida. A função `_selectDate` foi modificada para usar diretamente o `context` do `State` da tela, em vez de recebê-lo como parâmetro, evitando o uso de `BuildContext`s através de gaps assíncronos. Além disso, o callback `onPressed` do `IconButton` do calendário foi atualizado para chamar `_selectDate` sem passar o `context` explicitamente.

## Próximas Etapas (Opcional)

*   Implementar a abertura da URL de vídeo em um navegador externo para o placeholder de vídeo no `ApodScreen`.
*   Adicionar testes unitários para as camadas de domínio, dados e apresentação.
*   Adicionar mais opções de navegação ou personalização de tema, se desejado pelo usuário.
