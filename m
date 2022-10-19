From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc11: Update back to 11.3 on Darwin
Date: Wed, 19 Oct 2022 06:29:06 +0000
Message-ID: <196565.c1283497052@nixpkgs.nixlore.dev>
In-Reply-To: <196565@nixpkgs.nixlore.dev>
References: <196565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196565#issuecomment-1283497052
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, diffs in failures can be observed (after rebuilds progress) like
- x86_64: https://hydra.nixos.org/eval/1783747?compare=1783745
- aarch64: https://hydra.nixos.org/eval/1783747?compare=1783740
