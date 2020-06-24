From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsbabel: enable usb
Date: Wed, 24 Jun 2020 20:35:20 +0000
Message-ID: <91439.c649056650@nixpkgs.nixlore.dev>
In-Reply-To: <91439@nixpkgs.nixlore.dev>
References: <91439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91439#issuecomment-649056650
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closure size:
```
#new
nix path-info -S /nix/store/kqi6psn7wdpfjcvkjk6lxsmbzk5k9z26-gpsbabel-1.6.0
/nix/store/kqi6psn7wdpfjcvkjk6lxsmbzk5k9z26-gpsbabel-1.6.0	 1026930768

#old
nix path-info -S /nix/store/c6ckp8lc741pgx70gcw3kd68m5iy9hql-gpsbabel-1.6.0
/nix/store/c6ckp8lc741pgx70gcw3kd68m5iy9hql-gpsbabel-1.6.0	 1026889000
```
