"""Small helper so the repo has code next to its Terraform."""


def bucket_name(env: str) -> str:
    return f"web-probe-{env}"
