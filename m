From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: id3tool
Date: Thu, 27 Jan 2022 15:27:34 +0000
Message-ID: <157008.c1023333418@nixpkgs.nixlore.dev>
In-Reply-To: <157008@nixpkgs.nixlore.dev>
References: <157008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157008#issuecomment-1023333418
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not seem like this has been maintained for years?

FWIW nixpkgs already has `python3Packages.mutagen` which comes with the `mid3v2` CLI tool that should cover the use cases of `id3tool`.
