From: "Jurorno9" <Jurorno9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libCPR
Date: Tue, 13 Jun 2023 12:08:14 +0000
Message-ID: <237554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237554
X-GitHub-Login: Jurorno9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when adding libcpr as a dependenc in replit.nix file, or command `nix-shell -p libcpr` is run, error `error: undefined variable 'libcpr'` at (string):1:94 is thrown, and the installation fails

steps to reproduce
1) create a new replit.com progect 
2a) add libcpr to replit.nix under packages 
or
2b)run`nix-shell -p libcpr`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237554
