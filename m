From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 99: minio-2020-08-08T04-50-06Z: 1 advisory [7.7]
Date: Thu, 18 Feb 2021 19:41:40 +0000
Message-ID: <113468.c781589187@nixpkgs.nixlore.dev>
In-Reply-To: <113468@nixpkgs.nixlore.dev>
References: <113468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113468#issuecomment-781589187
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should just backport the changes from master: https://github.com/NixOS/nixpkgs/commits/b1eca3e3374213fb215e8a2fa382fcc4abeb143e/pkgs/servers/minio/default.nix
