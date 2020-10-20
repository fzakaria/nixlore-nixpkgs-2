From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terraform_0_13 providing wrong terraform version
Date: Tue, 20 Oct 2020 09:08:26 +0000
Message-ID: <101129.c712708641@nixpkgs.nixlore.dev>
In-Reply-To: <101129@nixpkgs.nixlore.dev>
References: <101129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101129#issuecomment-712708641
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:wave: @dmedinag, the terraform version at [`nixpkgs-21.03pre244772.502845c3e31`](https://github.com/nixos/nixpkgs/blob/502845c3e31ef3de0e424f3fcb09217df2ce6df6/pkgs/applications/networking/cluster/terraform/default.nix#L134-L136) is v0.13.3.

The link to `default.nix` you have provided points to `nixos-unstable` latest, which is ahead of `nixpkgs-21.03pre244772.502845c3e31`
