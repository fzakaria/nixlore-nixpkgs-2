From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab: Support Puma webserver
Date: Mon, 02 Nov 2020 07:43:19 +0000
Message-ID: <102444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102444
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
The default webserver in GitLab 12.9+ is no longer Unicorn, but Puma. Support for Unicorn is expected to be dropped dropped by Gitlab 14 (May 2021)

We should support Puma.

https://docs.gitlab.com/ee/administration/operations/puma.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102444
