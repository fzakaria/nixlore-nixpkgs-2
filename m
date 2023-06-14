From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopus: fix build on aarch64-linux
Date: Wed, 14 Jun 2023 08:54:05 +0000
Message-ID: <237208.c1590766850@nixpkgs.nixlore.dev>
In-Reply-To: <237208@nixpkgs.nixlore.dev>
References: <237208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237208#issuecomment-1590766850
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there's still something wrong with the aarch64-linux build (x86_64-linux seems OK):
https://hydra.nixos.org/build/223954841
