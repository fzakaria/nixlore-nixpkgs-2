From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Investigate Throth for dependency resolution
Date: Tue, 25 May 2021 07:32:49 +0000
Message-ID: <124344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124344
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Locking all Python packages used in our package set using for example poetry or pipenv is near impossible because of conflicts. Throth is a new, smarter, resolver allowing also for pinning/overriding.

https://discuss.python.org/t/thoth-an-enhanced-server-side-resolution-offered-to-the-python-community/8883

cc @adisbladis @DavHau @jonringer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124344
