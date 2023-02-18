From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssl: allow disabling ktls
Date: Sat, 18 Feb 2023 13:22:56 +0000
Message-ID: <216957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216957
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows disabling ktls on demand. E.g. for platforms where building with ktls fails.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216957
base-commit: f6f9829f50dc13807565b2b7d41fbbc0f41b9ba7
