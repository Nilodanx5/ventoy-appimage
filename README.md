# Ventoy AppImage

Empacotamento comunitário do Ventoy **1.1.18** para Linux x86_64. O pacote oficial do Ventoy não é um AppImage; este projeto transforma o arquivo oficial `ventoy-1.1.18-linux.tar.gz` em um AppImage e mantém o lançador que reinicia o próprio arquivo com `sudo`, para que a montagem da imagem continue acessível ao processo privilegiado.

> Este é um empacotamento não oficial e não é afiliado ao projeto Ventoy. O Ventoy é distribuído sob os termos definidos pelos seus autores; consulte a [página oficial de licença](https://www.ventoy.net/en/doc_license.html).

## Download e execução

Baixe `Ventoy-1.1.18-x86_64.AppImage` e `SHA256SUMS` deste projeto. Confira o hash e, em seguida, execute:

```bash
sha256sum --check SHA256SUMS
chmod +x Ventoy-1.1.18-x86_64.AppImage
./Ventoy-1.1.18-x86_64.AppImage
```

A primeira inicialização usa `sudo` e solicita a senha do administrador. O programa precisa desse acesso para listar, instalar ou atualizar o Ventoy em unidades de disco. O arquivo de destino pode ser formatado durante a instalação; confira com atenção o dispositivo selecionado e faça cópias dos dados importantes. Não escolha uma unidade de sistema por engano.

Este arquivo é somente para Linux **x86_64/amd64**. Não funciona em ARM64/aarch64. O AppImage contém a distribuição oficial do Ventoy, mas ainda depende das bibliotecas gráficas e de sistema fornecidas pela distribuição Linux. Em algumas distribuições, também é necessário suporte de execução AppImage/FUSE. Se a interface gráfica não iniciar, use o pacote Linux oficial ou a interface de linha de comando descrita na [documentação oficial](https://www.ventoy.net/en/doc_start.html).

## Versão e integridade da fonte

A versão empacotada é a Ventoy 1.1.18, publicada em 9 de outubro de 2026. O hash abaixo foi comparado com o informado na página oficial de download e no lançamento upstream:

```text
d86ff9de63d94c8b8f1f6b14d23c55af4b88e8207bf2893890892a6a97b1ad54  ventoy-1.1.18-linux.tar.gz
```

Fontes: [lançamento upstream no GitHub](https://github.com/ventoy/Ventoy/releases/tag/v1.1.18) e [downloads oficiais do Ventoy](https://www.ventoy.net/en/download.html).

## Reconstruir o AppImage

Em uma máquina Linux x86_64, instale `bash`, `curl`, `tar`, `sha256sum`, `file` e `squashfs-tools`. O script baixa o pacote oficial e o runtime x86_64 do AppImage, verifica ambos por SHA-256 e cria o arquivo final:

```bash
./build-appimage.sh
```

Para usar outra versão, passe a versão, o SHA-256 oficial do respectivo `.tar.gz` e, opcionalmente, a pasta de saída:

```bash
./build-appimage.sh 1.1.18 d86ff9de63d94c8b8f1f6b14d23c55af4b88e8207bf2893890892a6a97b1ad54 ./dist
```

O SHA-256 esperado da versão padrão está fixado no script. Para empacotar outra versão, confirme primeiro o valor no site oficial. O runtime AppImage também é validado por checksum antes da composição.

## Situação dos testes

O arquivo foi construído, teve seus checksums conferidos e foi extraído pelo runtime AppImage sob emulação x86_64. A interface gráfica e operações em um dispositivo USB ainda não foram testadas em uma máquina x86_64 nativa. Consulte [TESTING.md](TESTING.md) para os detalhes e próximos passos; esta versão deve ser tratada como uma prévia até concluir esses testes.

## O que mudou desde o empacotamento 1.1.12

- Ventoy atualizado de 1.1.12 para 1.1.18.
- AppImage reconstruído com a distribuição Linux oficial atual e um runtime Type 2 x86_64.
- Checagem de integridade SHA-256 para o pacote oficial e o runtime usado na construção.
- Lançador atualizado para repassar argumentos, conferir dependências e reiniciar o próprio AppImage com `sudo`.
- Metadados de desktop, ícone, instruções e arquivo de checksum incluídos.
- Script de construção incluído para futuras reconstruções.
