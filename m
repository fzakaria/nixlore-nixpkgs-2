From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [20.09] Staging
Date: Wed, 10 Feb 2021 19:22:52 +0000
Message-ID: <112373.c776955816@nixpkgs.nixlore.dev>
In-Reply-To: <112373@nixpkgs.nixlore.dev>
References: <112373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112373#issuecomment-776955816
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could also be a hydra issue
```
[11:22:13] jon@nixos ~/projects/nixpkgs (staging-20.09)
$ nix-build -A python37Packages.pytorch
/nix/store/s1ahjp7iri00785wgz228yf8ggdp5vfi-python3.7-pytorch-1.6.0
```
