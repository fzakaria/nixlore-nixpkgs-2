From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: expose services.restic.package option for restic backup module
Date: Sat, 04 Jun 2022 23:33:32 +0000
Message-ID: <176314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176314
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'd like to be able to customize the package in the `restic` backup service with some shell script wrappers. Can we get a `services.restic.package` option to compliment the current `services.restic.server.package`?

### Notify maintainers
@mbrgm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176314
