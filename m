From: "Maverickzero" <Maverickzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 5.10.{4,6} -> 5.11.1
Date: Thu, 23 Jun 2022 08:56:45 +0000
Message-ID: <178587.c1164140939@nixpkgs.nixlore.dev>
In-Reply-To: <178587@nixpkgs.nixlore.dev>
References: <178587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178587#issuecomment-1164140939
X-GitHub-Login: Maverickzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It works for me if I explicitely edit `~/.config/zoomus.conf` to say `enableWaylandShare=true`

Hmm interestingly enough it does not work for me if I do that. I also updated my PR to contain pipewire and it still does not work. Any idea what it could be?
