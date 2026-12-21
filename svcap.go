package main

import (
	"flag"
	"fmt"
	"strings"
	"unicode/utf8"
)

var Reset = "\033[0m"
var Red = "\033[31m"
var Green = "\033[32m"
var Yellow = "\033[33m"
var Blue = "\033[34m"
var Magenta = "\033[35m"
var Cyan = "\033[36m"
var White = "\033[97m"

func changeDefColor(code string) string {
	switch strings.ToLower(code) {
	case "red":
		return Red
	case "green":
		return Green
	case "yellow":
		return Yellow
	case "blue":
		return Blue
	case "magenta":
		return Magenta
	case "cyan":
		return Cyan
	default:
		return White
	}
}

func main() {
	captionPtr := flag.String("cap", "Caption", "Caption")

	var color string
	flag.StringVar(&color, "color", "white", "Colors: red, blue, green, yellow, magenta, cyan")

	flag.Parse()

	loverClr := strings.ToLower(color)
	defaultColor := changeDefColor(loverClr)

	boxWidth := 50
	textLen := utf8.RuneCountInString(*captionPtr)
	if textLen > boxWidth {
		boxWidth = textLen + 2
	}
	leftPad := (boxWidth - textLen) / 2
	rightPad := boxWidth - textLen - leftPad

	top := "┌" + strings.Repeat("─", boxWidth) + "┐"
	middle := "│" + strings.Repeat(" ", leftPad) + *captionPtr + strings.Repeat(" ", rightPad) + "│"
	bottom := "└" + strings.Repeat("─", boxWidth) + "┘"

	fmt.Printf("%c", '\n')
	fmt.Print(defaultColor)
	fmt.Println(top)
	fmt.Println(middle)
	fmt.Println(bottom)
	fmt.Print(Reset)
}
