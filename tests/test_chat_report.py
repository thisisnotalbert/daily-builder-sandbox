import subprocess
import sys
import unittest
from scripts.check_chat_report import validate


class ReportCheckTests(unittest.TestCase):
    def test_valid_unicode(self):
        self.assertEqual(validate('🌅 Awake\n📁 Details'), [])

    def test_stdin_cli(self):
        result = subprocess.run([sys.executable, 'scripts/check_chat_report.py', '-'],
                                input='hello', text=True, capture_output=True)
        self.assertEqual(result.returncode, 0, result.stderr)

    def test_missing_file_cli(self):
        result = subprocess.run([sys.executable, 'scripts/check_chat_report.py',
                                 'missing-report-file'], capture_output=True)
        self.assertEqual(result.returncode, 2)

    def test_empty(self):
        self.assertIn('report is empty', validate('  '))

    def test_line_limit(self):
        self.assertIn('exceeds 5 lines', validate('\n'.join(['x'] * 6)))

    def test_character_limit(self):
        self.assertEqual(validate('x' * 700), [])
        self.assertIn('exceeds 700 characters', validate('x' * 701))


if __name__ == '__main__':
    unittest.main()
