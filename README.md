# Homebrew Tap for Yankovinator-swift

This is a Homebrew tap for installing [Yankovinator-swift](https://github.com/shyamalschandra/Yankovinator-swift), an AI-powered song parody generator.

## Installation

Add this tap:

```bash
brew tap shyamalschandra/yankovinator-swift
```

Install Yankovinator-swift:

```bash
brew install yankovinator-swift
```

## Usage

After installation, you can use the `yankovinator` command:

```bash
yankovinator lyrics.txt --keywords themes.txt --output parody.txt
```

## Requirements

- macOS 13+ or iOS 16+
- Swift 6.2 or later
- Ollama installed and running
- Model: llama3.2:3b (install with `ollama pull llama3.2:3b`)

## Documentation

- [GitHub Repository](https://github.com/shyamalschandra/Yankovinator-swift)
- [Technical Paper](https://shyamalschandra.github.io/Yankovinator-swift/yankovinator.pdf)
- [Reference Manual](https://shyamalschandra.github.io/Yankovinator-swift/reference.pdf)

## License

Copyright (C) 2025, Shyamal Suhana Chandra

Invented by Shyamal Chandra

Contact **ssc56@duck.com** to license code for commercial and non-commercial purposes.
