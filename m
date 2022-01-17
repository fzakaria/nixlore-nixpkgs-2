From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-serve: add openFirewall option
Date: Mon, 17 Jan 2022 12:13:25 +0000
Message-ID: <155295.c1014456299@nixpkgs.nixlore.dev>
In-Reply-To: <155295@nixpkgs.nixlore.dev>
References: <155295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155295#issuecomment-1014456299
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since I can't think of any situations where someone would want to enable the service but not allow it to accept incoming connections.

Multiple network interfaces is a pretty good example why we have this policy.
