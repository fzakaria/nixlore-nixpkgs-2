From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: 1.6.10 -> 1.6.12
Date: Mon, 20 Mar 2023 07:58:51 +0000
Message-ID: <220540.c1475771071@nixpkgs.nixlore.dev>
In-Reply-To: <220540@nixpkgs.nixlore.dev>
References: <220540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220540#issuecomment-1475771071
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this regressed on `*-darwin` as you could also see from ofBorg CI here.  On Hydra: https://hydra.nixos.org/eval/1792278?filter=nim.
