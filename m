From: "spott" <spott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python311Full is python310?!
Date: Wed, 01 Feb 2023 04:30:14 +0000
Message-ID: <213899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213899
X-GitHub-Login: spott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In search.nixos.org, when you search for python311, python311Full shows up as having version 3.10.9 (rather than 3.11.1 that python311 has).  This also shows up when installing python311full in a flake, (which caused all sorts of "what am I doing wrong!?" hair pulling when the correct version of python didn't pop up.

### Expected behavior
python311Full should have version 3.11.

### Screenshots
https://user-images.githubusercontent.com/53284/215948054-15e515e6-e4d0-4708-a498-cd446387ef83.png

### Notify maintainers
@FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213899
