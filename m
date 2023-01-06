From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: An infinite recursion in `nix.settings`
Date: Fri, 06 Jan 2023 21:35:44 +0000
Message-ID: <181427.c1374161212@nixpkgs.nixlore.dev>
In-Reply-To: <181427@nixpkgs.nixlore.dev>
References: <181427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181427#issuecomment-1374161212
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @infinisil did we document this behavior and a solution?

Yeah there's a note [in a manual section](https://nixos.org/manual/nixos/stable/index.html#sec-freeform-modules) recommending to declare options
