From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add extraConfig
Date: Wed, 25 Nov 2020 01:29:38 +0000
Message-ID: <103323.c733404822@nixpkgs.nixlore.dev>
In-Reply-To: <103323@nixpkgs.nixlore.dev>
References: <103323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103323#issuecomment-733404822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am using Nextcloud for a while now and newer saw this use case.
> [user_external](https://github.com/nextcloud/user_external#readme) requires config modifications. I would love to do them declaratively.

Do you require them to be dynamic? Otherwise you could generate them with the help of nix.
