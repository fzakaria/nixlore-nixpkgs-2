From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klavaro: add link to changelog
Date: Wed, 26 Aug 2020 13:51:59 +0000
Message-ID: <96375.c680893165@nixpkgs.nixlore.dev>
In-Reply-To: <96375@nixpkgs.nixlore.dev>
References: <96375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96375#issuecomment-680893165
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

klavaro is not built with 

`[d@n:~/code/nixpkgs]$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 96375"`

probably because i have it already and the change does not influence the end package?
at least i don't get an error
