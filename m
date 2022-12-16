From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: Add `useRoutingFeatures` option
Date: Fri, 16 Dec 2022 23:47:58 +0000
Message-ID: <201119.r1221582169@nixpkgs.nixlore.dev>
In-Reply-To: <201119@nixpkgs.nixlore.dev>
References: <201119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201119#pullrequestreview-1221582169
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks a lot for the change, could you provide a notable change in release notes as this is fixing something a lot of people, including me, have been seeing on their machines regarding Tailscale usage. It would be nice to provide a heads-up for 23.05 (and unstable users).

Please do mention to explicitly use `client`/`server`/`both` if rp filtering or ip forwarding is needed.
