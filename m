From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hugin crashes
Date: Thu, 31 Aug 2023 13:08:26 +0000
Message-ID: <218452.c1701009252@nixpkgs.nixlore.dev>
In-Reply-To: <218452@nixpkgs.nixlore.dev>
References: <218452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218452#issuecomment-1701009252
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dandanue thanks for your report!

Seems like a new problem has emerged and was patched 12h ago without my notice https://github.com/NixOS/nixpkgs/pull/252453.

Will be back-ported here https://github.com/NixOS/nixpkgs/pull/252567

I will close this issue for now. Please open a new one in case you still experience any errors.
