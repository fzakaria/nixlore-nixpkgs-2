From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gobetween, kustomize: remove deleteVendor, enable checks
Date: Wed, 12 Aug 2020 10:19:06 +0000
Message-ID: <95247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95247
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither of these have a vendor directory to delete so `deleteVendor` is a no op.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95247
base-commit: 66dd4f3829d81d7a82c7d8b62cf69887614e997c
