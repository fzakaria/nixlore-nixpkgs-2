From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: systemd unit hardening of exporters
Date: Fri, 20 Aug 2021 13:12:17 +0000
Message-ID: <133189.c902683221@nixpkgs.nixlore.dev>
In-Reply-To: <133189@nixpkgs.nixlore.dev>
References: <133189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133189#issuecomment-902683221
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think marking it as broken is the first step to removing it.

I can add `meta.broken` to the openvpn exporter package, but how can I disable the test? Should I comment it?
