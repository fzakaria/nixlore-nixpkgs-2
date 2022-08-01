From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samtools: Fix cross-compilation
Date: Mon, 01 Aug 2022 15:21:39 +0000
Message-ID: <182705.c1201345625@nixpkgs.nixlore.dev>
In-Reply-To: <182705@nixpkgs.nixlore.dev>
References: <182705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182705#issuecomment-1201345625
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reworked this as mentioned (copied `htslib` to `nativeBuildInputs`) and rewrote the commit message
