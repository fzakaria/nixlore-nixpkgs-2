From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmlbird: fix build with python 3.8
Date: Sun, 20 Sep 2020 16:36:55 +0000
Message-ID: <98298.c695807556@nixpkgs.nixlore.dev>
In-Reply-To: <98298@nixpkgs.nixlore.dev>
References: <98298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98298#issuecomment-695807556
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

interesting... wonder if there's a way to fix this more broadly for nixos

However, this would also mean that users which are non-nixos linux would also see their distribution as "nix". But I'm not sure if that's a terrible thing, as nix essentially act as a guest OS
