From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sioyek build fails with mupdf 1.20.x
Date: Tue, 23 Aug 2022 14:44:16 +0000
Message-ID: <187823.c1224177326@nixpkgs.nixlore.dev>
In-Reply-To: <187823@nixpkgs.nixlore.dev>
References: <187823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187823#issuecomment-1224177326
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we just use the vendored copy of mupdf, that's the only way supported by upstream I guess.

I think that works the best, though I'm unsure of how that's normally done in nixpkgs. Do you perhaps know of any other packages with vendored submodule dependencies I could reference?
