From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request for texlive package: expl3
Date: Wed, 25 Jan 2023 22:14:52 +0000
Message-ID: <211145.c1404298695@nixpkgs.nixlore.dev>
In-Reply-To: <211145@nixpkgs.nixlore.dev>
References: <211145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211145#issuecomment-1404298695
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are currently using a month-old snapshot:
https://github.com/NixOS/nixpkgs/blob/22a908687751c8423213f94c1c5b09244b30bbf9/pkgs/tools/typesetting/tex/texlive/default.nix#L120-L124

The next planned update to target nixos 23.05 is to switch to texlive 2022-final once that is frozen sometime in March. You are welcome to do an update in between, feel free to submit a PR.
