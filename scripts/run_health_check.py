import argparse
import os
import sys
import urllib.request

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
ENV_DIR = os.path.join(SCRIPT_DIR, '..', 'environments')


def load_env(environment):
    env_path = os.path.join(ENV_DIR, f"{environment}.env")
    if not os.path.exists(env_path):
        raise FileNotFoundError(f"Environment config not found: {env_path}")

    result = {}
    with open(env_path, 'r', encoding='utf-8') as file:
        for line in file:
            if not line.strip() or line.strip().startswith('#'):
                continue
            key, _, value = line.partition('=')
            result[key.strip()] = value.strip()
    return result


def check_health(url):
    try:
        with urllib.request.urlopen(url, timeout=10) as response:
            status = response.status
            body = response.read().decode('utf-8')
            print(f"Health endpoint reachable, status={status}")
            print(body)
            return 0
    except Exception as exc:
        print(f"Health check failed for {url}: {exc}", file=sys.stderr)
        return 1


def main():
    parser = argparse.ArgumentParser(description='Run automated health inspection for an environment.')
    parser.add_argument('--environment', required=True, help='Environment name (dev or prod)')
    args = parser.parse_args()

    try:
        config = load_env(args.environment)
    except FileNotFoundError as exc:
        print(str(exc), file=sys.stderr)
        sys.exit(1)

    health_url = config.get('APP_HEALTH_URL')
    if not health_url:
        print('APP_HEALTH_URL is not configured for this environment.', file=sys.stderr)
        sys.exit(1)

    print(f"Inspecting health for environment '{args.environment}' using {health_url}")
    exit_code = check_health(health_url)
    sys.exit(exit_code)


if __name__ == '__main__':
    main()
