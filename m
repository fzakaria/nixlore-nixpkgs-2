From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fix broken lisp-packages-new or mark them broken
Date: Sun, 13 Nov 2022 23:14:50 +0000
Message-ID: <201094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201094
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the most prominent failing dependencies on the nixos-unstable channel right now and should be addressed before the 22.11 branch-off.

![Screenshot 2022-11-14 at 00-12-48 nixos trunk-combined 1785383](https://user-images.githubusercontent.com/131599/201549690-8249909f-d39c-4fc6-b6f9-a3103707b083.png)

https://malob.github.io/nix-review-tools-reports/nixos:trunk-combined/nixos_trunk-combined_1785383.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201094
