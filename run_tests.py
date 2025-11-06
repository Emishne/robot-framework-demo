from dotenv import load_dotenv
import subprocess
import sys
import os

# Get the directory where this script is located
script_dir = os.path.dirname(os.path.abspath(__file__))
env_path = os.path.join(script_dir, '.env')

# Load environment variables from .env file with explicit path
load_dotenv(dotenv_path=env_path, override=True)

# Get the test file from command line, or use default
if len(sys.argv) > 1:
    test_file = sys.argv[1]
else:
    test_file = "tests"  # Run all .robot files in current directory

# Run the robot test
result = subprocess.run(["robot", test_file], env=os.environ)
sys.exit(result.returncode)