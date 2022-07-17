From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Allow to build and run VMs on Darwin
Date: Sun, 17 Jul 2022 13:48:04 +0000
Message-ID: <180222.r1041118987@nixpkgs.nixlore.dev>
In-Reply-To: <180222@nixpkgs.nixlore.dev>
References: <180222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180222#pullrequestreview-1041118987
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've moved `pkgs` parameter to `virtualisation.host.pkgs` and updated host-guest mapping for QEMU parameters.
