From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2021-12-03
Date: Wed, 15 Dec 2021 16:42:09 +0000
Message-ID: <148396.c994967327@nixpkgs.nixlore.dev>
In-Reply-To: <148396@nixpkgs.nixlore.dev>
References: <148396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148396#issuecomment-994967327
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid I still see quite a lot of regressions (closing a thousand): https://hydra.nixos.org/eval/1731037?compare=1730968

On a quick glance into some sample of new errors, I saw boost relatively often.
