From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Bootstrap on RISC-V using gccgo
Date: Fri, 20 Jan 2023 05:42:52 +0000
Message-ID: <211717.c1397946876@nixpkgs.nixlore.dev>
In-Reply-To: <211717@nixpkgs.nixlore.dev>
References: <211717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211717#issuecomment-1397946876
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we use `gccgo` here? See https://github.com/NixOS/nixpkgs/pull/207681.

Also some of the concerns from https://github.com/NixOS/nixpkgs/pull/207681#issuecomment-1365101429 and https://github.com/NixOS/nixpkgs/pull/207681#issuecomment-1364844859 apply here as well.
