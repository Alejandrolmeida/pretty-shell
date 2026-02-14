# Contributing to Pretty Shell

First off, thank you for considering contributing to Pretty Shell! 🎉

## How Can I Contribute?

### Reporting Bugs

Before creating bug reports, please check the existing issues to avoid duplicates. When you create a bug report, include as many details as possible:

- Use a clear and descriptive title
- Describe the exact steps to reproduce the problem
- Provide specific examples
- Describe the behavior you observed and what you expected
- Include your environment details (OS, shell version, terminal emulator)

### Suggesting Enhancements

Enhancement suggestions are tracked as GitHub issues. When creating an enhancement suggestion:

- Use a clear and descriptive title
- Provide a detailed description of the suggested enhancement
- Explain why this enhancement would be useful
- List any examples of how it works in other tools (if applicable)

### Pull Requests

1. Fork the repository
2. Create a new branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Test your changes thoroughly on the target platform(s)
5. Commit your changes (`git commit -m 'Add some amazing feature'`)
6. Push to the branch (`git push origin feature/amazing-feature`)
7. Open a Pull Request

#### Pull Request Guidelines

- Update the README.md with details of changes if applicable
- Update the documentation with any new features or changes
- Test on both Linux/WSL and Windows PowerShell if your changes affect both platforms
- Follow the existing code style
- Keep commits atomic and well-described

## Development Setup

### Testing Bash Scripts

```bash
# Use ShellCheck for linting
shellcheck scripts/setup-ubuntu.sh

# Test in a clean Ubuntu Docker container
docker run -it ubuntu:latest bash
```

### Testing PowerShell Scripts

```powershell
# Use PSScriptAnalyzer for linting
Install-Module -Name PSScriptAnalyzer -Scope CurrentUser
Invoke-ScriptAnalyzer -Path scripts/install-powershell-config.ps1
```

## Code Style

### Bash Scripts
- Use 4 spaces for indentation
- Include comments for complex logic
- Use meaningful variable names in UPPER_CASE for globals
- Add error handling with `set -e`
- Include logging functions for user feedback

### PowerShell Scripts
- Follow PowerShell best practices
- Use approved verbs for functions
- Include comment-based help
- Add parameter validation where appropriate
- Use Write-Host with colors for user feedback

## Theme Development

When modifying the Oh-My-Posh theme:
- Test with various screen widths
- Ensure icons render correctly with Nerd Fonts
- Keep performance in mind - avoid expensive operations
- Test with and without git repositories
- Test with and without conda environments

## Documentation

- Keep the README.md up to date
- Update the detailed setup guides in `docs/` when needed
- Include code examples for new features
- Add troubleshooting sections for common issues

## Questions?

Feel free to open an issue with the label `question` if you need help or clarification.

Thank you for contributing! 🙏
