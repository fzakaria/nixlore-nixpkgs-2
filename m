From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune-unwrapped: 2021.11.08 -> 2022.10.31
Date: Mon, 05 Dec 2022 14:02:42 +0000
Message-ID: <198836.c1337422460@nixpkgs.nixlore.dev>
In-Reply-To: <198836@nixpkgs.nixlore.dev>
References: <198836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198836#issuecomment-1337422460
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Luflosi no but feel free to override `stdenv` to `gcc11Stdenv` on linux-aarch64 to fix this issue.
