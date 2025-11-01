//
//  ViewController.swift
//  Apple Pie
//
//  Created by user70 on 02/09/25.
//

import UIKit
class ViewController: UIViewController {

    @IBOutlet weak var treeImageView: UIImageView!
    @IBOutlet weak var correctWordLebel: UILabel!
    @IBOutlet weak var scoreLabel: UILabel!
    @IBOutlet var letterButtons: [UIButton]!
    
    var listOfWords = ["suchitra shankar srivastava", "Vishwajeet Singh Chauhan" , "Amish Mathur" , "vallabhai patel" , "Rohit sharma"]
    let incorrectMovesAllowed = 7
    var totalWins = 0 {
        didSet{
            newRound()
        }
    }
    var totalLosses = 0 {
        didSet{
            newRound()
        }
    }
    
    var currentGame : Game!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        newRound()
    }
    @IBAction func letterButtonPressed(_ sender: UIButton) {
        sender.isEnabled = false
        let letterString = sender.configuration!.title!
        let letter = Character(letterString.lowercased())
        currentGame.playerGuessed(letter: letter)
        updateGameState()
    }
    
    func newRound(){
        if(!(listOfWords.isEmpty)){
            let newWord = listOfWords.removeFirst()
            currentGame = Game(word: newWord, incorrectMovesRemaining: incorrectMovesAllowed, guessedLetters: [])
            enableLetterButtons(true)
            updateUI()
            
        }
        else{
            enableLetterButtons(false)
        }
    }
    
    func updateUI(){
        var letters : [String] = []
        for letter in currentGame.formattedWord{
            letters.append(String(letter))
        }
        let wordWithSpacing = letters.joined(separator: " ")
        correctWordLebel.text = wordWithSpacing
        scoreLabel.text = "Wins: \(totalWins), Losses: \(totalLosses)"
        treeImageView.image = UIImage(named: "Tree \(currentGame.incorrectMovesRemaining)")
        
    }
    
    func updateGameState(){
        if(currentGame.incorrectMovesRemaining == 0){
            totalLosses += 1
        }
        else if(currentGame.word == currentGame.formattedWord){
            totalWins += 1
        }
        else{
            updateUI()
        }
        
    }
    
    func enableLetterButtons(_ enable : Bool){
        for button in letterButtons{
            button.isEnabled = enable
        }
    }
}

