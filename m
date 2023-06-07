From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use `hostPlatform.system` in `nixos-generate-config`
Date: Wed, 07 Jun 2023 04:37:54 +0000
Message-ID: <228133.c1579870273@nixpkgs.nixlore.dev>
In-Reply-To: <228133@nixpkgs.nixlore.dev>
References: <228133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228133#issuecomment-1579870273
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks things for cross-compiled installer images.
