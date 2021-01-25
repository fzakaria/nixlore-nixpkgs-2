From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nodePackages: regenerate with node2nix 1.9.0"
Date: Mon, 25 Jan 2021 10:48:41 +0000
Message-ID: <110752.c766728160@nixpkgs.nixlore.dev>
In-Reply-To: <110752@nixpkgs.nixlore.dev>
References: <110752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110752#issuecomment-766728160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 let's revert it. Weird situation.

Ah possible solution right now would be to follow @raboof way to only update node2nix to 1.9.0 without regenerating zigbee2mqtt but still getting the node2nix 1.9.0 files in.
