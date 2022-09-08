From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packet Tracer 8 does not launch on sway (nixos-22.05)
Date: Thu, 08 Sep 2022 18:59:54 +0000
Message-ID: <190314.c1241109418@nixpkgs.nixlore.dev>
In-Reply-To: <190314@nixpkgs.nixlore.dev>
References: <190314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190314#issuecomment-1241109418
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is XWayland enabled there?

AFAIK PacketTracer doesn't work natively with Wayland

https://search.nixos.org/options?channel=22.05&show=programs.xwayland.enable&from=0&size=50&sort=relevance&type=packages&query=xwayland
