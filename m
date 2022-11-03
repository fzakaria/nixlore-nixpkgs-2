From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Thu, 03 Nov 2022 04:27:02 +0000
Message-ID: <173949.c1301627682@nixpkgs.nixlore.dev>
In-Reply-To: <173949@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#issuecomment-1301627682
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to be more risk than what it's worth, also considering that the release will reach end of life two months from now.

OK. In that case I'll probably abstain from making a backport (as at least for me it's nothing too pressing and mainly what i would need is to gracefully handle unexpected zero padding).
