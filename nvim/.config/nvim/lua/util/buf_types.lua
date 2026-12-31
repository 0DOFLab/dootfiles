-- =============================================================================
-- Programming Languages
-- =============================================================================

ProgBuf = {
  -- C/C++
  "*.c",
  "*.h",
  "*.cpp",
  "*.hpp",
  -- Rust
  "*.rs",
  -- Interpreted Languages
  "*.lua",
  "*.vim",
  "*.m",
  "*.oct",
  "*.py",
  "*.sh",
  "*.zsh",
  "*.java",
  -- Web
  "*.css",
  "*.html",
  "*.js",
  "*.jsx",
  "*.ts",
  "*.tsx",
  "*.xml",
  -- Configuration and Serialization
  "*.toml",
  "*.yml",
  "*.yaml",
  "*.json",
  -- Build tools
  "makefile",
  "Makefile",
  "*.mk",
  "*.make",
  "CMakeLists.txt",
}

ProgFileType = {
  -- C/C++
  "c",
  "cpp",
  -- Build tools
  "cmake",
  "make",
  -- Rust
  "rust",
  -- Configuration and Serialization
  "toml",
  "yaml",
  "json",
  -- Interpreted Languages
  "vim",
  "lua",
  "sh",
  "zsh",
  "java",
  "python",
  -- Web
  "css",
  "html",
  "javascript",
  "typescript",
  "xml",
}

-- =============================================================================
-- PlantUML
-- =============================================================================

UmlBuf = { "*.puml" }
UmlFileType = { "plantuml" }

-- =============================================================================
-- Markup/Writing Languages
-- =============================================================================

DocBuf = {
  "*.md",
  "*.tex",
  "*.txt",
}

DocFileType = {
  "markdown",
  "tex",
}

-- =============================================================================
-- Combined
-- =============================================================================

AllBuf = vim.tbl_extend("keep", ProgBuf, UmlBuf, DocBuf)
AllFileType = vim.tbl_extend("keep", ProgFileType, UmlFileType, DocFileType)
