From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request to change configuration of hydra r-updates jobset
Date: Fri, 17 Sep 2021 00:38:25 +0000
Message-ID: <138210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138210
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to request a change to the configuration of the r-updates jobset (https://hydra.nixos.org/jobset/nixpkgs/r-updates) to alter the nixpkgs input to point at the r-updates branch in my fork (https://github.com/jbedo/nixpkgs.git) rather than peti's. As one of the current codeowners of r/rPackages I would like to be able to manage staging and testing of this tree.

Moving r-updates to a branch of nixpkgs rather than my fork, as is done with haskell-updates, would also be fine with me if that's more appropriate.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138210
