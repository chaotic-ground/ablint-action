module "repo" {
  source = "git::https://github.com/chaotic-ground/terraform-github-chaotic-repository?ref=v1.0.1"

  name        = "ablint-action"
  description = "GitHub Action that runs ablint, a linter for Amber"
  required_checks = [
    "actionlint",
    "findings",
    "latest (ubuntu-24.04-arm)",
    "latest (ubuntu-latest)",
    "no-long-comments",
    "pinned",
    "repository-only",
    "rumdl",
    "semantic-pull-request",
    "taplo",
    "typos",
    "yamllint",
    "zizmor",
  ]
  github_actions = var.github_actions
}

import {
  id = "ablint-action"
  to = module.repo.github_repository.this
}
import {
  for_each = var.github_actions ? {} : { alerts = 0 }
  id       = "ablint-action"
  to       = module.repo.github_repository_vulnerability_alerts.this[each.value]
}
import {
  id = "ablint-action:30527340"
  to = module.repo.github_repository_ruleset.default
}
