From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: davinci-resolve: version missing
Date: Mon, 04 Sep 2023 07:48:23 +0000
Message-ID: <253232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253232
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![Screenshot from 2023-09-04 09-31-25](https://github.com/NixOS/nixos-search/assets/91113/50243b74-3aef-481a-9969-8451bcdb7e27)

The version exist in the package definition, but is not shown.

https://github.com/NixOS/nixpkgs/blob/84e8b009ee98ece64d6faa9fbde9c88584d4a08e/pkgs/applications/video/davinci-resolve/default.nix#L31

Not the reason:

- unfree license (works for other unfree packages)
- using insecure dependency (not anymore on unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253232
