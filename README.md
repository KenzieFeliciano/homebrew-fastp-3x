# Homebrew tap for fastp-3x

[fastp-3x](https://github.com/KenzieFeliciano/fastp-3x) is fastp v1.3.7, more than 3× faster on one Apple Silicon core, with byte-identical output.

```sh
brew install KenzieFeliciano/fastp-3x/fastp-3x
fastp-3x -i reads.fastq -o cleaned.fastq -w 1 -j report.json -h report.html
```

The command is `fastp-3x`, so it can sit next to Homebrew's own `fastp`. It takes the same options as fastp 1.3.7. It needs an Apple Silicon Mac; the first install builds it from source, which takes a few minutes.
