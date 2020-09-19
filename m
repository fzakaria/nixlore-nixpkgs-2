From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: problem signing in via google when chrome is default browser
Date: Sat, 19 Sep 2020 19:00:16 +0000
Message-ID: <97782.c695344811@nixpkgs.nixlore.dev>
In-Reply-To: <97782@nixpkgs.nixlore.dev>
References: <97782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97782#issuecomment-695344811
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work with firefox? If not, sounds like an upstream issue to me - maybe they have updated their Google auth urls and the update hasn't landed in their releases. I can confirm that as of now we have their most updated version in Nixpkgs.
