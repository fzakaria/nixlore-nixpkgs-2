From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vaultwarden admin panel can't read server version
Date: Wed, 15 Feb 2023 01:05:21 +0000
Message-ID: <216409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216409
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Vaultwarden is able to retrieve the latest version of the software but unable to determine its own version.
This does however work for the web vault.

### Steps To Reproduce
Go to https://your-vaultwarden-instance/admin/diagnostics.

### Screenshots
![screenshot](https://user-images.githubusercontent.com/6806011/218897973-9843440d-742c-4247-81d4-862b76e2c8ab.png)

### Notify maintainers
@msteen @ivan

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216409
