From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-02-01
Date: Mon, 13 Feb 2023 10:04:46 +0000
Message-ID: <214010.c1427660148@nixpkgs.nixlore.dev>
In-Reply-To: <214010@nixpkgs.nixlore.dev>
References: <214010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214010#issuecomment-1427660148
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `*-linux` would be good enough for merging today: https://hydra.nixos.org/eval/1790607?compare=1790600&filter=linux (even though not without some regressions)

but `*-darwin` is really behind, still less than 50% rebuilt.
