From: "rjshrjndrn" <rjshrjndrn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wgnord: Dynamic configuration path
Date: Thu, 03 Aug 2023 09:47:42 +0000
Message-ID: <246942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246942
X-GitHub-Login: rjshrjndrn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

wgnord looks for the changes in `/var/lib/wgnord` which is not available. So changing it to `$out`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/246942
base-commit: 1a794a3e4b28c311a39449198a304a0dbed9cc00
