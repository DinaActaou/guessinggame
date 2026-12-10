README.md: guessinggame.sh
	echo "# Guessing Game Project" > README.md
	echo "" >> README.md
	echo "## Date and Time" >> README.md
	echo "Make was run at: $$(date)" >> README.md
	echo "" >> README.md
	echo "## Lines of Code" >> README.md
	echo "Number of lines in guessinggame.sh: $$(wc -l < guessinggame.sh | tr -d ' ')" >> README.md

clean:
	rm -f README.md
