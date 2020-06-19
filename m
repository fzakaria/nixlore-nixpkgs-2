From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: 6.10.12 -> 6.11.2
Date: Fri, 19 Jun 2020 23:43:34 +0000
Message-ID: <91130.c646899270@nixpkgs.nixlore.dev>
In-Reply-To: <91130@nixpkgs.nixlore.dev>
References: <91130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91130#issuecomment-646899270
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not clear on whether I actually built with sandboxing or not. The sandboxing option linked for NixOS in the PR template says the default value for `useSandbox` is `true`. However [this wiki page](https://nixos.wiki/wiki/Nix#Sandboxing) says "Sandboxes are not enabled by default." In my case on NixOS I haven't set the option at all.
