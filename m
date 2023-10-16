From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.monai: 1.2.0 -> 1.3.0
Date: Mon, 16 Oct 2023 21:04:52 +0000
Message-ID: <260739.c1765272710@nixpkgs.nixlore.dev>
In-Reply-To: <260739@nixpkgs.nixlore.dev>
References: <260739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260739#issuecomment-1765272710
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
source> trying https://github.com/Project-MONAI/MONAI/archive/refs/tags/1.3.0.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> 100 11.7M    0 11.7M    0     0  8924k      0 --:--:--  0:00:01 --:--:-- 1571k
source> unpacking source archive /build/1.3.0.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/5h1h69fqw91ki8zds43qhfnf9srscnlq-source.drv':
         specified: sha256-wjpHgDNNxPC4b0Yy6zponGZPHV9qGSnbLfccMeick3I=
            got:    sha256-h//igmSV1cPAFifE1woIluSyGwZBRByYMLqeY3oLHnk=
error: 1 dependencies of derivation '/nix/store/ip74mc9vnjp21s53jdxvwhvkqh5jzsxw-python3.11-monai-1.3.0.drv' failed to build
