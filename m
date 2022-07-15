From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles: return autoupdater
Date: Fri, 15 Jul 2022 15:02:37 +0000
Message-ID: <169493.c1185632566@nixpkgs.nixlore.dev>
In-Reply-To: <169493@nixpkgs.nixlore.dev>
References: <169493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169493#issuecomment-1185632566
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I still disagree with 
1. move logic from maintainers script to nix-update, until it become official update way
2. that it is far better, because I don't want to use more tools than works and comfortable to me
However, with those lines nix-update will keep works, and it downgrades nothing

Also, @SuperSandro2000  if you want to choose the only script way to update package, why don't I see you in package maintainers list?
