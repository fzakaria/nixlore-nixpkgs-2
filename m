From: "bclement-ocp" <bclement-ocp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Improve `fetchFromGitLab` manual
Date: Mon, 05 Jun 2023 16:32:12 +0000
Message-ID: <236111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236111
X-GitHub-Login: bclement-ocp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improve the documentation of `fetchFromGitLab` to mention the `domain` argument, used to specify a GitLab instance.

This also updates the `fetchFromGitHub` documentation to mention `githubBase`, even though custom GitLab hosts are more common than custom GitHub hosts in the OSS world.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/236111
base-commit: 24c182b71917fe5360ad34fd5ffe4bfc0dcd4aac
