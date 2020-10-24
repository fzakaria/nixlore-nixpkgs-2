From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-xmpp-alerts: 0.4.2 -> 0.5.1; apply RFC 42
Date: Sat, 24 Oct 2020 22:50:41 +0000
Message-ID: <100274.c716065355@nixpkgs.nixlore.dev>
In-Reply-To: <100274@nixpkgs.nixlore.dev>
References: <100274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100274#issuecomment-716065355
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we are waiting for upstream and/or the required fixes you can probably start adding a nixos module based on https://github.com/andir/infra/blob/e078bda5b9dafbfff2216a8e9131ce180196c362/config/servers/mon/xmpp-alerts.nix.
