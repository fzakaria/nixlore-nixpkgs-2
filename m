From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k3s: updateScript updated
Date: Wed, 06 Oct 2021 18:14:20 +0000
Message-ID: <140790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140790
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* k3s: updateScript updated

@JesusMtnez Update script is working for me. Feel free to test it. 
On nixpkgs root, run: `pkgs/applications/networking/cluster/k3s/update.sh`
It should properly update `pkgs/applications/networking/cluster/k3s/default.nix`.

Once PR is merged, the bot will update overnight (runs once a day), logs here:
https://r.ryantm.com/log/updatescript/k3s/

On any problem, feel free to fix the script (that is the real solution).

Look forward to more contributions from you. :-)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140790
base-commit: 8b512253b4b680b0eac13f30d93f8ec42406c5e1
