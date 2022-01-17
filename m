From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-serve: add openFirewall option
Date: Mon, 17 Jan 2022 23:15:37 +0000
Message-ID: <155295.c1014946976@nixpkgs.nixlore.dev>
In-Reply-To: <155295@nixpkgs.nixlore.dev>
References: <155295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155295#issuecomment-1014946976
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Multiple network interfaces is a pretty good example why we have this policy.

That's a really good point; I didn't think of that. I've changed it so it defaults to false now :)
