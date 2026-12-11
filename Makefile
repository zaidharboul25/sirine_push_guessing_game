.PHONY: all clean

all: README.md

README.md: guessinggame.sh Makefile
	@echo "Generating README.md..."
	@{ \
		echo "# Guessing Game"; \
		echo; \
		echo "A Bash program that asks the user to guess the number of regular files in the current directory."; \
		echo; \
		echo "## Project details"; \
		echo; \
		echo "- **Project title:** Guessing Game"; \
		echo "- **Makefile run date and time:** $$(date '+%Y-%m-%d %H:%M:%S %Z')"; \
		echo "- **Lines of code in guessinggame.sh:** $$(wc -l < guessinggame.sh | tr -d ' ')"; \
		echo; \
		echo "## How to run"; \
		echo; \
		echo '```bash'; \
		echo 'chmod +x guessinggame.sh'; \
		echo 'bash guessinggame.sh'; \
		echo '```'; \
		echo; \
		echo "## How to play"; \
		echo; \
		echo "Enter your estimate when prompted. The program tells you whether your guess is too low or too high and keeps asking until you find the correct number."; \
	} > README.md

clean:
	rm -f README.md
