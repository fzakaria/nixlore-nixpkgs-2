From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Thu, 22 Dec 2022 05:35:10 +0000
Message-ID: <207115.rc1055108098@nixpkgs.nixlore.dev>
In-Reply-To: <207115.rc1054880660@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.rc1054880660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1055108098
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/freeipa/ipa-client-install b/pkgs/os-specific/linux/freeipa/ipa-client-install
> @@ -0,0 +1,5 @@
> +#!/bin/sh
> +
> +echo "ipa-client-install is not available on NixOS. Please see services.ipa.client, instead."
> +
> +exit 1

Done.
