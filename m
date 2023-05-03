From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] system76-scheduler: don't enable unconditionally
Date: Wed, 03 May 2023 07:37:02 +0000
Message-ID: <229617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229617
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

system76-scheduler is always enabled, which is an oversight.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229617
base-commit: abc97d3572dec126eba9fec358eb2f359a944683
