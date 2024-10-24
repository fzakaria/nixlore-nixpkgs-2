From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv: binaries with capabilities cannot make use of them
Date: Thu, 24 Oct 2024 05:45:55 +0000
Message-ID: <217119.c2434353553@nixpkgs.nixlore.dev>
In-Reply-To: <217119@nixpkgs.nixlore.dev>
References: <217119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217119#issuecomment-2434353553
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova See [option](https://github.com/Atemu/nixos-config/blob/acafd5f47ddaa0d63de85e5d34cb8fca3ff64347/modules/gaming/module.nix#L12-L21) and [implementation](https://github.com/Atemu/nixos-config/blob/acafd5f47ddaa0d63de85e5d34cb8fca3ff64347/modules/gaming/module.nix#L117-L122) in my config aswell as https://github.com/NixOS/nixpkgs/pull/321663 (or [my port](https://github.com/Atemu/nixos-config/blob/61752e2c0f5a449dfb50cd774ddd509f2381f7f6/modules/amdgpu/module.nix)).
