From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: Add 16.20.1 to permittedInsecurePackages in release.nix
Date: Fri, 23 Jun 2023 16:04:55 +0000
Message-ID: <239400.c1604493872@nixpkgs.nixlore.dev>
In-Reply-To: <239400@nixpkgs.nixlore.dev>
References: <239400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239400#issuecomment-1604493872
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please drop the formatting changes, they are not necessary and would only hinder merging this PR.
Also, please do the same thing as in #238443 i.e. adding a comment in the package definition to prevent further issues.

cc @drupol who did the same PR in #239406.
