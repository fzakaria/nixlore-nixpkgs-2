From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking] make openssh changes no a mass rebuild
Date: Fri, 19 Nov 2021 23:13:39 +0000
Message-ID: <146702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

openssh is security critical and making changes to it trigger less rebuilds allows to update it faster, possibly without a staging cycle.

### Steps to reproduce

Change openssh and rebuild your system.

## Technical details

Will follow.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146702
