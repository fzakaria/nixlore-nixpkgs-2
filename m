From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasm: 2.15.05 -> 2.16.01
Date: Sun, 25 Dec 2022 18:40:58 +0000
Message-ID: <207292.c1364723196@nixpkgs.nixlore.dev>
In-Reply-To: <207292@nixpkgs.nixlore.dev>
References: <207292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207292#issuecomment-1364723196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Support for the rdf format has been discontinued and all the RDOFF utilities has been removed.
> Support for the RDOFF output format and the RDOFF tools have been removed. The RDOFF tools had already been broken since at least NASM 2.14. For flat code the ELF output format recommended; for segmented code the obj (OMF) output format.
