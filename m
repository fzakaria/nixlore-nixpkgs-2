From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [REVIEW] codefresh: init at 0.74.8
Date: Fri, 04 Dec 2020 23:35:30 +0000
Message-ID: <105183.c739077242@nixpkgs.nixlore.dev>
In-Reply-To: <105183@nixpkgs.nixlore.dev>
References: <105183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105183#issuecomment-739077242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 Following the steps to add a package to nodePackages there were a lot of changes to node-packages.nix. Is that expected and does that mean I have to then validate every nodepackage works after this change?
> 

Yeah, we need to update them all at once and no you don't need to test every package.
