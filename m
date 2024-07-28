From: "unlux" <unlux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire, unable to set up filter chain via configuration.nix
Date: Sun, 28 Jul 2024 20:38:20 +0000
Message-ID: <193176.c2254637581@nixpkgs.nixlore.dev>
In-Reply-To: <193176@nixpkgs.nixlore.dev>
References: <193176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193176#issuecomment-2254637581
X-GitHub-Login: unlux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
error: The option `services.pipewire.extraConfig."pipewire/pipewire.conf.d/99-input-denoising.conf"' does not exist. Definition values:
       - In `/nix/store/318v6ykv94kgh9hwzgpc81zz0vmbds9a-source/modules/system/noisecancel.nix':
           {
             source = <derivation 99-input-denoising.conf>;
           }
```
:cry:
