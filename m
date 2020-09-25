From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] config.users.ldap: do not include nss module if turned off
Date: Fri, 25 Sep 2020 10:05:58 +0000
Message-ID: <98731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98731
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The option existed, but wasn't applied correctly.

###### Things done

- [x] In use at Mayflower since 2017
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98731
base-commit: 236eb73d1bd3bd734995c51acd2ec0611f5af64f
