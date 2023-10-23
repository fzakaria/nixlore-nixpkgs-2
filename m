From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeswitch python module
Date: Mon, 23 Oct 2023 07:22:25 +0000
Message-ID: <226585.c1774577271@nixpkgs.nixlore.dev>
In-Reply-To: <226585@nixpkgs.nixlore.dev>
References: <226585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226585#issuecomment-1774577271
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a good look at this, but it appears that Python support is broken upstream, with a number of bug reports, and so far no response. I was getting a compile error due to using a deprecated Python API.

No chance of getting this fixed until upstream is fixed, so will close this for now.
