From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: Fix build on Rosetta and musl arm64
Date: Thu, 06 Jul 2023 13:01:46 +0000
Message-ID: <241281.c1623641877@nixpkgs.nixlore.dev>
In-Reply-To: <241281@nixpkgs.nixlore.dev>
References: <241281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241281#issuecomment-1623641877
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That commit only touched x86_64-darwin, so if nothing else helped the musl cases, they'd surely remain.
