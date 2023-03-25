From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS does not boot with WQHD (1440p) displays in default configuration on amdgpu
Date: Sat, 25 Mar 2023 14:35:30 +0000
Message-ID: <154132.c1483839966@nixpkgs.nixlore.dev>
In-Reply-To: <154132@nixpkgs.nixlore.dev>
References: <154132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154132#issuecomment-1483839966
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I repeat.
Right now, on my end, NixOS boots fine on a 1440p monitor with the default configuration from `nixos-generate-config`. (Which doesn't have `boot.initrd.kernelModules = [ amdgpu ];`)
Is that the case for you?
