From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-04-05
Date: Wed, 12 Apr 2023 15:50:26 +0000
Message-ID: <224806.c1505516736@nixpkgs.nixlore.dev>
In-Reply-To: <224806@nixpkgs.nixlore.dev>
References: <224806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224806#issuecomment-1505516736
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * some variants of `llvmPackages_*` got broken (by https://github.com/NixOS/nixpkgs/pull/209870)
>       https://hydra.nixos.org/build/214886749
>       https://hydra.nixos.org/build/215014044

Fixed by:
- https://github.com/NixOS/nixpkgs/pull/225846
