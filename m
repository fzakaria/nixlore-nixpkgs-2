From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve: > curl: (3) URL rejected: Malformed input to a URL function
Date: Tue, 11 Jul 2023 02:00:08 +0000
Message-ID: <242091.c1629986272@nixpkgs.nixlore.dev>
In-Reply-To: <242091@nixpkgs.nixlore.dev>
References: <242091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242091#issuecomment-1629986272
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stelcodes Yeah, @bew is right. Even the [arch package](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=davinci-resolve)  where a lot of this is source from is suffering from the same error. Trying to see if I can get it to work rn, stay tuned
