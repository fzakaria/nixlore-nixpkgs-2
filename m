From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add xdg-utils/bin to PATH
Date: Thu, 17 Feb 2022 12:21:03 +0000
Message-ID: <160462.c1042893434@nixpkgs.nixlore.dev>
In-Reply-To: <160462@nixpkgs.nixlore.dev>
References: <160462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160462#issuecomment-1042893434
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Tagging listed maintainers to see if they'd like to give it a thumbs up/down/feedback: @ixmatus @primeos @equirosa~~
EDIT: Forgot `ofborg` did this, sorry for noise =/

Things to keep in mind:
- https://discourse.nixos.org/t/making-xdg-open-more-resilient/16777/5
- Slack's package does the same as done in this PR
- Search results of "discord link" in nixpkgs issues seem to always conclude with "install xdg-utils".

Ref. last point; I wrote this PR in the spirit of adhering to the hermetic philosophy of Nix/NixOS.
