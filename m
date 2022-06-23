From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.equinix: init at 1.5.0
Date: Thu, 23 Jun 2022 17:29:53 +0000
Message-ID: <177947.c1164683105@nixpkgs.nixlore.dev>
In-Reply-To: <177947@nixpkgs.nixlore.dev>
References: <177947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177947#issuecomment-1164683105
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting a hash mismatch with nixpkgs-review:
```
error: hash mismatch in fixed-output derivation '/nix/store/s9aadlk0hnnp211dps9wwyh7mr6dyx6c-source-v1.5.0.drv':
         specified: sha256-+NrEP5x9/ymNb2qSdMyHNu7rjUtYxDT5Nv70vMxfTJw=
            got:    sha256-Ll+1g8MBmTiuNn7i+fZuCKJUoi3w5nRO0Co2GhcnArE=
```
