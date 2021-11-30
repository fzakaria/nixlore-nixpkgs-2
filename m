From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vscode/vscodium add use wayland
Date: Tue, 30 Nov 2021 16:27:24 +0000
Message-ID: <147945.c982800933@nixpkgs.nixlore.dev>
In-Reply-To: <147945@nixpkgs.nixlore.dev>
References: <147945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147945#issuecomment-982800933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't this conflict with #147557?

I am using wayland more by accident since plasma switched to it by accident and then kept wayland. I think it is very nice that I can just log into x11 and wayland with the same package set without a rebuild. Thats why I am in very strong favor of fixing this globally via the above quoted PR instead of on a per package basis.
