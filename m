From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netdata: add configDir option
Date: Sun, 09 Jan 2022 17:06:49 +0000
Message-ID: <147248.c1008337057@nixpkgs.nixlore.dev>
In-Reply-To: <147248@nixpkgs.nixlore.dev>
References: <147248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147248#issuecomment-1008337057
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks ok to me, there's only one netdata so it doesn't hurt that it symlinks in /etc and it's nice for debugging/tweaking before updating the configuration. :+1:
