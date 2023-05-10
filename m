From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerdfonts: fontconfig has some fonts registered for which the font files don't exist
Date: Wed, 10 May 2023 10:16:38 +0000
Message-ID: <230895.c1541870847@nixpkgs.nixlore.dev>
In-Reply-To: <230895@nixpkgs.nixlore.dev>
References: <230895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230895#issuecomment-1541870847
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not certain that `fc-cache -f` solves the problem. When I ran it, some codepoints rendered using a font different than I had expected.
