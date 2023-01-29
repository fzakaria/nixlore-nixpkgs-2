From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: add option for explicitly named network interfaces
Date: Sun, 29 Jan 2023 19:42:24 +0000
Message-ID: <178290.c1407752573@nixpkgs.nixlore.dev>
In-Reply-To: <178290@nixpkgs.nixlore.dev>
References: <178290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178290#issuecomment-1407752573
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, while _evaluation_ got fixed, some of the tests fail or time out. (And they work if I revert this PR and the fixups.) And so the `nixos-unstable` channel is still blocked. https://hydra.nixos.org/build/207314144#tabs-constituents

I'm fine with reverting this PR as it requires clearly more work at the moment I guess.
