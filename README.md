# Ateliê de Cerâmica - Aplicativo Flutter

Aplicativo desenvolvido em Flutter e Dart para gerenciar localmente registros de peças em um ateliê de cerâmica, utilizando armazenamento em memória com `StatefulWidget` e `setState`.

---

## O que você precisa ter instalado

Para rodar o projeto localmente:

- Flutter SDK (versão 3.11 ou superior)
- Git
- Visual Studio Code ou Android Studio (com as extensões Flutter e Dart)
- Google Chrome, Microsoft Edge ou um emulador Android/iOS para executar a interface

---

## Como rodar o Projeto

1. Clone o repositório:
```bash
git clone (https://github.com/guigaxin/atelie-ceramica-app-flutter.git)
```

2. Entre na pasta do projeto:
```bash
cd atelie-ceramica-app-flutter
```

3. Baixe as dependências:
```bash
flutter pub get
```

4. Execute o aplicativo:
```bash
flutter run
```

---

## Funcionalidades do Aplicativo

A aplicação trabalha com uma lista em memória e navegação entre duas telas (`TelaPrincipal` e `TelaFormulario`).

| Requisito | Operação | Comportamento |
|---|---|---|
| 1. Listagem | Exibição em lista | Apresenta os registros em memória mostrando **Objeto** como título e **Argila** e **Cor** como subtítulo |
| 2. Cadastro | Novo registro | Botão **Novo** abre o formulário em branco com os três campos obrigatórios para salvar uma nova peça |
| 3. Edição | Alteração de registro | Tocar em um item abre o formulário preenchido e atualiza os dados sem criar duplicata na lista |
| 4. Exclusão | Remoção de registro | Ícone de lixeira remove o item selecionado da lista após confirmação |
| 5. Validação | Verificação de campos | Impede o salvamento de campos vazios ou contendo apenas espaços, atualizando a lista imediatamente |

---

## Exemplo de registro

Registro inicial carregado automaticamente ao abrir o aplicativo para teste:

```json
{
  "objeto": "Vaso",
  "argila": "Branca",
  "cor": "Azul"
}
```

---

## Estrutura do Projeto

- `lib/main.dart`: Telas da aplicação, navegação e gerenciamento de estado em memória.
- `pubspec.yaml`: Configurações e dependências do projeto Flutter.
- `test/widget_test.dart`: Testes automatizados de widget da tela principal.
