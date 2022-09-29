From: "baronleonardo" <baronleonardo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enhancement: disable system.autoUpgrade when on metered network
Date: Thu, 29 Sep 2022 08:32:17 +0000
Message-ID: <193480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193480
X-GitHub-Login: baronleonardo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I need a way to stop autoUpgrade from auto run if I'm on a metered network (like 4G/5G broadband)

### Expected behavior
something like `system.autoUpgrade.disableOnMeteredNetwork`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193480
