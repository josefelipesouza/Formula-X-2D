# Formula X 2D (Race Formula X)

Jogo de corrida 2D com visão **top down** (de cima), feito em **Lua** com o framework **LÖVE 0.10.2**.

## Sobre o jogo

Race Formula X é um jogo 2D estilo top down: a câmera mostra a pista vista de cima, e o jogador controla o carro pela pista.

## Tecnologias

- **Linguagem:** Lua
- **Framework:** [LÖVE (Love2D) 0.10.2](https://github.com/love2d/love/releases/tag/0.10.2)
- **Biblioteca/Engine auxiliar:** Super Toast
- **IDE:** [ZeroBrane Studio](https://studio.zerobrane.com/)

> Importante: o projeto foi feito para o LÖVE **0.10.2** (veja `t.version` no `conf.lua`). Versões mais novas (11.x) podem apresentar incompatibilidades, como a escala das cores, que na 0.10 vai de 0 a 255.

## Estrutura do projeto

- `main.lua`: ponto de entrada do jogo
- `conf.lua`: configurações da janela e dos módulos do LÖVE

## Como rodar

### Opção 1: pelo ZeroBrane Studio

1. Baixe o LÖVE 0.10.2 (zip portátil `love-0.10.2-win64.zip`) e extraia em uma pasta, por exemplo `C:\love-0.10.2-win64\`.
2. Abra o ZeroBrane Studio.
3. Vá em *Edit → Preferences → Settings: User* e adicione o caminho do executável:
   ```lua
   path.love = [[C:\love-0.10.2-win64\love.exe]]
   ```
4. Reinicie o ZeroBrane Studio.
5. Abra o `main.lua` do projeto (*File → Open*).
6. Defina a pasta do projeto em *Project → Project Directory → Set From Current File*.
7. Selecione o interpretador em *Project → Lua Interpreter → LÖVE*.
8. Rode com **F6** (*Project → Run*). Para parar, use **Shift+F5**.

### Opção 2: pela linha de comando

Com o LÖVE 0.10.2 instalado, na pasta do projeto:

```bash
love .
```

## Controles

| Tecla | Ação |
|-------|------|
| ⬆️ Seta para cima | Acelera |
| ⬇️ Seta para baixo | Freia |
| ➡️ Seta para direita | Vira para a direita |
| ⬅️ Seta para esquerda | Vira para a esquerda |

## Itens

É possível usar itens para obter vantagem na corrida. Basta usar as teclas:

| Tecla | Item |
|-------|------|
| **Q** | Míssil |
| **W** | Explosivo |
| **E** | Armadilha |
| **R** | Escudo |

## Pausa

| Tecla | Ação |
|-------|------|
| **P** | Pausa o jogo |

## Autor

José Felipe ([@josefelipesouza](https://github.com/josefelipesouza))