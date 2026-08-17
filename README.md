# US Phone Number Extractor
---------------------------
A fast and lightweight Bash script designed to extract, clean, and deduplicate US phone numbers from raw text or log files using Perl-Compatible Regular Expressions (PCRE).

## Features
- **PCRE Matching:** Supports various US phone number formats `(123) 456-7890`, `123-456-7890`, `1234567890`.
- **Deduplication:** Automatically sorts and filters unique entries.
- **Error Handling:** Validates file existence and command-line arguments.

## Usage

```bash
# Make the script executable
chmod +x Phone_Extraction.sh

# Run the script with an input file
./Phone_Extraction.sh input_file.txt
