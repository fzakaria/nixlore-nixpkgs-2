From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init `nixVersions.minimum` and fix `lib` tests for all Nix versions
Date: Thu, 22 Jun 2023 09:59:51 +0000
Message-ID: <234070.c1602358428@nixpkgs.nixlore.dev>
In-Reply-To: <234070@nixpkgs.nixlore.dev>
References: <234070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234070#issuecomment-1602358428
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport to 23.05 needed?  It still won't pass with latest Nix version, which seems problematic, e.g. https://github.com/NixOS/nix/pull/8569
