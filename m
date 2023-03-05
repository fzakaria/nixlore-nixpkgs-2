From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: fix mtu after switching netns.
Date: Sun, 05 Mar 2023 17:12:27 +0000
Message-ID: <219549.r1325250506@nixpkgs.nixlore.dev>
In-Reply-To: <219549@nixpkgs.nixlore.dev>
References: <219549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219549#pullrequestreview-1325250506
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice catch!
Seems to have slipped through #189176

Applies to 22.11 as well, so I added the backport label

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
