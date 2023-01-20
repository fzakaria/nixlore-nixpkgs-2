From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Espressobin firmware
Date: Fri, 20 Jan 2023 01:21:30 +0000
Message-ID: <211673.c1397813454@nixpkgs.nixlore.dev>
In-Reply-To: <211673@nixpkgs.nixlore.dev>
References: <211673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211673#issuecomment-1397813454
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently have a policy not to add vendor kernels to nixpkgs, donno if that applies to uboot as well. But usually these hardware specific bits would be a better fit for https://github.com/NixOS/nixos-hardware.
