From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Add myself (turion) to maintainer list
Date: Wed, 17 Feb 2021 07:01:13 +0000
Message-ID: <113320.c780351249@nixpkgs.nixlore.dev>
In-Reply-To: <113320@nixpkgs.nixlore.dev>
References: <113320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113320#issuecomment-780351249
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please make sure that all the packages you've listed here are currently building and not marked broken.

I had a look, pretty sure that this is the case.

> I don't think we have any automatic process for notifying you if the packages get marked broken, but sometimes @peti will ping you in a comment.

Maybe we should look into having one? I don't know whether nixpkgs has such a mechanism in general. If it had, we might hook into it somehow. If not, we could still look into writing our own little bot for that maybe?
