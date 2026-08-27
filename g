



export class Player {
    constructor(game) {
        this.game = game
        this.height = 320
        this.width = 320
        this.x = 0  // across. this is obvious stuff cmon now. use thes to move the player.
        this.y = this.game.height - this.height // this is bc html canvas y is inverted. y starts from  the top of the canvas. say the canvas is 10 cm and the sprite is 6. subtracting gives you 4 which is the amount of units you'd need to travel to get to 6. So y is basically distance from top.
        this.idle = document.getElementById('witch')
        this.sprint = 2
    }

        update(keyArray){
            if(keyArray)
            this.keyArray = keyArray
            if(this.keyArray.includes('ArrowRight')){
            this.x++ }
            if(this.keyArray.includes('ArrowLeft')){
            this.x-- }
                        if(this.keyArray.includes('ArrowDown')){
            this.y++ }
            if(this.keyArray.includes('ArrowUp')){
            this.y-- }
            if(this.keyArray.includes('Enter') && this.keyArray.includes('ArrowRight'))
                {
                    this.x++ * this.sprint}

            if(this.keyArray.includes('Enter') && this.keyArray.includes('ArrowLeft'))
                { this.x-- * this.sprint
                }

        }
        anim(ctx){
        for(let i = 0; i < 400; i++){
            console.log(i + "number")
            console.log( ctx + "context")
        if (i % 2 > 0){

            ctx.drawImage(this.idle, 0, 0, this.width, this.height, this.x, this.y, this.width, this.height)

            }
        else{
            ctx.drawImage(this.idle, 320, 0, this.width, this.height, this.x, this.y, this.width, this.height)
         
        }}
        }
        draw(context){ // this is for drawing the sprite! 
                   setInterval(this.anim, 6000, context)
        }
}



    