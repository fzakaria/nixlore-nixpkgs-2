From: "AmandaCameron" <AmandaCameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prometheus/pihole: Remove interval argument.
Date: Wed, 14 Dec 2022 14:29:42 +0000
Message-ID: <191539.c1351500929@nixpkgs.nixlore.dev>
In-Reply-To: <191539@nixpkgs.nixlore.dev>
References: <191539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191539#issuecomment-1351500929
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a force-push with a rebased version, will see if later updates fixed the docs, if not we might just have to deal with no mkRemovedOptionModule, because I don't understand why that's happening. Also this should probably be backported at this point, since the pihole exporter doesn't work without it.

I appologise for disappearing, but my social spoons for dealing with PRs and such are very limited.
