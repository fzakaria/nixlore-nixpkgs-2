From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uptime-kuma: add ping in path
Date: Sat, 21 Jan 2023 21:59:26 +0000
Message-ID: <212001.c1399340565@nixpkgs.nixlore.dev>
In-Reply-To: <212001@nixpkgs.nixlore.dev>
References: <212001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212001#issuecomment-1399340565
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be backported because users using 22.11 for their nixos channel and unstable.uptime-kuma as the package will see their setup broken.
