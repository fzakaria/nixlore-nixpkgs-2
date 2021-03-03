From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.transmission-rpc: 0.11 -> 3.2.2
Date: Wed, 03 Mar 2021 22:49:20 +0000
Message-ID: <112237.c790128342@nixpkgs.nixlore.dev>
In-Reply-To: <112237@nixpkgs.nixlore.dev>
References: <112237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112237#issuecomment-790128342
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are indeed different packages on pypi, but the difference is that the other was unmaintained. The new pypi is the maintained fork of the old (and very outdated) package. It should work (TM) just as before :)

Else home-assistent really needs to update, and it should be done upstream

On 3 March 2021 23.37.23 CET, Martin Weinelt <notifications@github.com> wrote:
>Home-assistant was still using that one. And they're different packages on PyPi.
>
>--
>You are receiving this because you authored the thread.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/112237#issuecomment-790122433
