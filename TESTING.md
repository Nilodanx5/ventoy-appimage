# Estado dos testes — Ventoy AppImage 1.1.18

## O que foi verificado

- O arquivo Linux `ventoy-1.1.18-linux.tar.gz` foi baixado do lançamento oficial do Ventoy e seu SHA-256 conferiu com o valor publicado pelo upstream: `d86ff9de63d94c8b8f1f6b14d23c55af4b88e8207bf2893890892a6a97b1ad54`.
- O runtime x86_64 do AppImage foi conferido por SHA-256 antes de ser usado na construção.
- Os scripts `AppRun.script` e `build-appimage.sh` passaram na verificação de sintaxe do Bash (`bash -n`).
- O artefato foi reconhecido como ELF x86_64 e o checksum do AppImage foi verificado contra `SHA256SUMS`.
- O runtime conseguiu extrair o AppImage e os arquivos de aplicação esperados foram encontrados no sistema de arquivos SquashFS.

A construção aconteceu em um ambiente ARM64. O teste de extração do runtime x86_64 foi feito com emulação QEMU; portanto, isso valida o formato e a estrutura do pacote, mas não equivale a executar nativamente o programa em uma distribuição x86_64.

## O que ainda não foi testado

- A abertura da interface gráfica do Ventoy em um desktop Linux x86_64 real.
- Compatibilidade com bibliotecas gráficas, FUSE e políticas `sudo` de distribuições específicas.
- Seleção, instalação ou atualização de Ventoy em um dispositivo USB físico.
- A operação do launcher a partir de menus de aplicativos do desktop.

Não houve gravação ou formatação de dispositivo USB durante a preparação deste pacote. Essas verificações devem ser feitas pelo usuário em ambiente seguro, usando uma unidade de teste sem dados importantes e conferindo cuidadosamente o dispositivo selecionado.

## Próxima validação

Esta branch é uma prévia para revisão, não uma declaração de release final. Depois de testar em uma máquina Linux x86_64, registre os resultados para a interface gráfica e para o uso de USB. Somente após a confirmação do usuário as alterações deverão ser mescladas na branch principal e marcadas como finalizadas.
