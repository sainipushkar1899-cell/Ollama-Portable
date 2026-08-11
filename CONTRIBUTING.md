# Contributing to OllamaPortable

We welcome contributions! Whether you have a bug report, a new model to add, or enhancements to the launcher script, your help makes this project better.

## How to Contribute

1. **Fork the repository** on GitHub.
2. **Create a new branch** for your changes:
   ```
   git checkout -b my-feature-branch
   ```
3. **Make your changes**. Ensure that any new files are added to the repository and that the `.gitignore` excludes temporary files (see below).
4. **Run the launcher** (`run_portable.bat`) to verify that everything still works on a Windows machine.
5. **Commit your changes** with clear, descriptive commit messages.
6. **Push your branch** to your fork and open a Pull Request against the `main` branch.

## Code Style & Guidelines

- Use **CRLF** line endings for Windows batch files.
- Keep the repository free of large generated files; include only necessary binaries and model data.
- Update the `README.md` if you add new features or supported models.

## Reporting Issues

If you encounter a bug or have a feature request, please open an issue on GitHub. Include:
- A clear description of the problem.
- Steps to reproduce the issue.
- Any relevant environment details (Windows version, whether CUDA is present, etc.).

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

*Thank you for helping improve OllamaPortable!*