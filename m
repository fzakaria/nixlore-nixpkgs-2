From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terraform hcloud provider moved
Date: Mon, 17 Aug 2020 11:32:09 +0000
Message-ID: <95602.c674827553@nixpkgs.nixlore.dev>
In-Reply-To: <95602@nixpkgs.nixlore.dev>
References: <95602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95602#issuecomment-674827553
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixable by adding it to `slugs` in `pkgs/applications/networking/cluster/terraform-providers/update-all`.
