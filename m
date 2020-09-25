From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] prometheus postfix exporter: misc
Date: Fri, 25 Sep 2020 12:31:33 +0000
Message-ID: <98746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98746
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Fix access to showq, and add a test demonstrating this
- Improve the defaults (use the default showq path and use the systemd journal for logs).

###### Things done

- [x] Ran tests
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98746
base-commit: 6b0794caa5b73704080d91aa2b16111159d1e120
