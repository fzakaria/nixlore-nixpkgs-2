From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add `virtualisation.memorySize < 2048` assertion on 32bit
Date: Sat, 27 May 2023 15:08:18 +0000
Message-ID: <234266.c1565479312@nixpkgs.nixlore.dev>
In-Reply-To: <234266@nixpkgs.nixlore.dev>
References: <234266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234266#issuecomment-1565479312
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be breaking nixos tests for me on nixos x86_64 https://github.com/NixOS/nixpkgs/pull/234399#issuecomment-1565478096
