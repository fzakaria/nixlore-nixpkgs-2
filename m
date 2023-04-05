From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add Lisp team as maintainers of Lisp packages
Date: Wed, 05 Apr 2023 16:55:36 +0000
Message-ID: <224842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224842
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set the default value of the `meta.maintainers` attribute to the Lisp team for all packages in the Lisp ecosystem. Is this what we want?

This will apply to all "libraries" i.e. `sbclPackages.*`. "Programs" such as stumpwm or Nyxt, or the Lisp compilers themselves, already have maintainers

See #218870

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224842
base-commit: 37e8b04cc76a2af79994b2b4439bf67e00559082
