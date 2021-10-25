From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: disable t5003 on darwin
Date: Mon, 25 Oct 2021 06:15:27 +0000
Message-ID: <142801.r787689947@nixpkgs.nixlore.dev>
In-Reply-To: <142801@nixpkgs.nixlore.dev>
References: <142801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142801#pullrequestreview-787689947
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Apparently](https://hydra.nixos.org/eval/1715910?filter=gitMinimal), aarch64-darwin wasn't affected by the issue, but let's keep the patching simple as written.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
