From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: add support for -native-compiler yes
Date: Thu, 06 Apr 2023 13:38:00 +0000
Message-ID: <224110.c1499079088@nixpkgs.nixlore.dev>
In-Reply-To: <224110@nixpkgs.nixlore.dev>
References: <224110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224110#issuecomment-1499079088
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  23 packages failed to build:
>    coq_nativePackages.coqeal
>    coq_nativePackages.interval
>    coq_nativePackages.mathcomp

Those are a bit worrying (mathcomp works in Coq CI for instance).
