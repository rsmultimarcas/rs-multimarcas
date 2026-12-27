# RS Multimarcas

Loja virtual da RS Multimarcas.

## Publicar pelo GitHub Pages
1. Abra **Settings** do repositório.
2. Entre em **Pages**.
3. Em **Build and deployment**, selecione **Deploy from a branch**.
4. Escolha a branch **main** e a pasta **/(root)**; salve.
5. Aguarde o GitHub Pages publicar e use o endereço exibido nessa tela.

## Atualizar o catálogo
Edite o arquivo `index.html` e localize `const products = [];`. Adicione os produtos nesse formato:

```js
const products = [
  {
    name: "Nome do produto",
    description: "Descrição breve",
    price: "R$ 199,90",
    image: "imagens/nome-da-foto.jpg"
  }
];
```

Envie as fotos para uma pasta `imagens` no repositório e informe o caminho correto em `image`.

## Configurar WhatsApp
No mesmo arquivo, localize `const WHATSAPP_NUMBER = "";` e informe o número com código do país e DDD, somente números (exemplo: `5531999999999`).

## Importante
Esta primeira versão é uma vitrine estática. O catálogo é atualizado manualmente no código. Login administrativo, estoque, pedidos e pagamentos online exigem uma etapa adicional com backend e autenticação segura; não insira senhas ou chaves privadas neste arquivo.
