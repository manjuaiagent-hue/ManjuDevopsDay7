import argparse
import os
import sys

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
ENV_DIR = os.path.join(SCRIPT_DIR, '..', 'environments')
DEPLOY_DIR = os.path.join(SCRIPT_DIR, '..', 'deployed')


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


def main():
    parser = argparse.ArgumentParser(description='Provision an environment from config files.')
    parser.add_argument('--environment', required=True, help='Environment name (dev or prod)')
    args = parser.parse_args()

    try:
        config = load_env(args.environment)
    except FileNotFoundError as exc:
        print(str(exc), file=sys.stderr)
        sys.exit(1)

    print(f"Provisioning environment '{args.environment}' with the following settings:")
    for key, value in config.items():
        print(f"  {key}={value}")

    os.makedirs(DEPLOY_DIR, exist_ok=True)
    deployed_path = os.path.join(DEPLOY_DIR, f"{args.environment}-deployment.json")
    with open(deployed_path, 'w', encoding='utf-8') as deployed:
        deployed.write('{\n')
        deployed.write(f'  "environment": "{args.environment}",\n')
        for i, (key, value) in enumerate(config.items()):
            comma = ',' if i < len(config) - 1 else ''
            deployed.write(f'  "{key}": "{value}"{comma}\n')
        deployed.write('}\n')

    print(f"Environment provisioned and deployment manifest written to {deployed_path}")


if __name__ == '__main__':
    main()
