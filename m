From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binfmt armv7 not working on aarch64 linux on Apple M1 CPU
Date: Tue, 03 May 2022 13:25:09 +0000
Message-ID: <171297.c1116094544@nixpkgs.nixlore.dev>
In-Reply-To: <171297@nixpkgs.nixlore.dev>
References: <171297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171297#issuecomment-1116094544
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source of the problem is here: https://github.com/NixOS/nixpkgs/blob/83beeb19acf9e39cfd941f5514dc55a3e63f4175/lib/systems/parse.nix#L189
