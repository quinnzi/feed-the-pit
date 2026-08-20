


export class Player {
    constructor(game) {
        this.game = game
        this.height = 32
        this.width = 32
        this.x = 0  // across. this is obvious stuff cmon now. use thes to move the player.
        this.y = this.game.height - this.height 
        this.main = document.getElementById('witch')
    }

        update(){

        }

        draw(context){ // this is for drawing the sprite!
        
         context.drawImage(this.main, 0, 0, this.width, this.height, this.x, this.y, this.width, this.height)
        }
}