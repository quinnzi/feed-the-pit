import {Player} from './player.mjs'


window.addEventListener('load', function(){

    const gameBoard = canvas1;
    const board = gameBoard.getContext("2d");
    gameBoard.width = 1250
   gameBoard.height = 800

    class Game {
        constructor(width, height) {
            this.width = width
            this.height = height
            this.player = new Player(this)
             this.main = document.getElementById('witch')
        }
        update(){

        }

        draw(context){ // this is for drawing the sprite!
           this.player.draw(context)
        }
    }

    const game = new Game(gameBoard.width, gameBoard.height)
    function move(){
        game.draw(board)
        requestAnimationFrame(move)
    }
    move()
})
