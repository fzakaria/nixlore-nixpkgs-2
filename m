From: "ElXreno" <ElXreno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atlauncher: 3.4.28.1 -> 3.4.30.0
Date: Fri, 28 Jul 2023 18:56:50 +0000
Message-ID: <244855.c1656186649@nixpkgs.nixlore.dev>
In-Reply-To: <244855@nixpkgs.nixlore.dev>
References: <244855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244855#issuecomment-1656186649
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm not mistaken, you forgot to update the hash in the last commit.
```
error: hash mismatch in fixed-output derivation '/nix/store/jdcarzjkh9bbk993haibddhqm6wrskad-ATLauncher-3.4.30.0.jar.drv':
         specified: sha256-k7XxVDcApbZPz/kBdt0P6cy+MBd3L75KscDliDFgsfY=
            got:    sha256-eSb+qH/ZoPpeOyIuoJsEpecG7uUyh0vkqZzNuxriRuI=
```
