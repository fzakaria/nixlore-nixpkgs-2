From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl unable to establish ssl connections since update to 21.11
Date: Mon, 06 Dec 2021 17:49:52 +0000
Message-ID: <148686.c987010294@nixpkgs.nixlore.dev>
In-Reply-To: <148686@nixpkgs.nixlore.dev>
References: <148686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148686#issuecomment-987010294
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this with `curl https://www.webtoons.com/en`, `https://curl.se` returns a certificate that doesn't explode.
