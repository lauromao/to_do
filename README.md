# MeuTodo (Flutter + GetX)

App de lista de tarefas com 8 telas: Splash, Login, Home, Nova/Editar tarefa,
Concluídas, Categorias e Configurações (as quatro últimas ficam em abas).

## Como rodar

### Opção A: copiar para o seu projeto `to_do` (recomendada)
1. Substitua a pasta `lib/` e o arquivo `pubspec.yaml` do seu projeto pelos desta pasta.
2. Copie a pasta `assets/` (troque `Logo_ToDo.jpg` pela sua logo, se quiser).
3. Na pasta do projeto: `flutter pub get` e `flutter run -d chrome`.

### Opção B: usar esta pasta como projeto novo
1. Dentro desta pasta: `flutter create .` (gera android, ios, web etc.).
2. Apague `test/widget_test.dart`, se foi criado.
3. `flutter pub get` e `flutter run -d chrome`.

Login: qualquer e-mail com `@` e senha com 6+ caracteres.

## Arquitetura (MVC com GetX)

```
lib/
├── main.dart              GetMaterialApp, tema, rotas, binding inicial
├── models/task.dart       Modelo imutável (copyWith)
├── controllers/           Estado e regras (GetxController, Rx*)
├── screens/               Telas (GetView + Obx), sem regra de negócio
├── widgets/               Componentes reutilizáveis
├── routes/                Nomes de rotas, GetPage e AuthMiddleware
├── bindings/              Injeção de dependências por rota
└── theme/                 Temas claro e escuro
```

Fluxo: tela (Obx) observa o Controller, que guarda o estado em RxList/RxString/RxBool.
Navegação: Get.toNamed / Get.offNamed / Get.back, sem BuildContext.
