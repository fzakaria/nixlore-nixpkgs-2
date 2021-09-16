From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to enable `CONFIG_DEBUG_INFO=y` `CONFIG_DEBUG_INFO_BTF=y` in the kernel
Date: Thu, 16 Sep 2021 13:00:26 +0000
Message-ID: <136515.c920879382@nixpkgs.nixlore.dev>
In-Reply-To: <136515@nixpkgs.nixlore.dev>
References: <136515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136515#issuecomment-920879382
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

creating a option called `boot.kernelPatches.extraNativeBuildInputs` or something like that would probably be a good choice
