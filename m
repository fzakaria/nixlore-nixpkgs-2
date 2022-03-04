From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.base_0_12: Add dune_1 to build inputs for dune.configurator
Date: Fri, 04 Mar 2022 07:28:39 +0000
Message-ID: <162636.c1058906820@nixpkgs.nixlore.dev>
In-Reply-To: <162636@nixpkgs.nixlore.dev>
References: <162636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162636#issuecomment-1058906820
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came to about the some conclusion as your patch, I tried adding you as a co-author to the commit but I think it's basically your diff now, it fixes all the packages I could find that complained about `dune.configurator` in my tests.
