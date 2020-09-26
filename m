From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsibreak: 0.12.8 -> 0.12.13
Date: Sat, 26 Sep 2020 09:45:17 +0000
Message-ID: <98747.c699471179@nixpkgs.nixlore.dev>
In-Reply-To: <98747@nixpkgs.nixlore.dev>
References: <98747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98747#issuecomment-699471179
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, the process becomes less and less clear-cut the further the stable and master branches drift apart, but it continues to apply to packages that are broken in _both_ stable and master. If a package is working in master, the task is to figure out what made it work again and whether the fix is non-invasive enough to be brought across to stable.
