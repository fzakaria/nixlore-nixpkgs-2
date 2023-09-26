From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Advanced options
Date: Tue, 26 Sep 2023 18:23:21 +0000
Message-ID: <257300.c1736060375@nixpkgs.nixlore.dev>
In-Reply-To: <257300@nixpkgs.nixlore.dev>
References: <257300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257300#issuecomment-1736060375
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might have exaggerated by saying 30. I didn't suggest hiding any. We already have that functionality with `internal` and `visibility`.

> see all of them since they are all important.

I don't know. Is `boot.loader.grub.font` important?

> writing the config yourself or out of tree module

What if I'm the maintainer and I'm happy to provide the functionality?

> The "settings" format is a nice escape hatch too.

We have plenty of options that aren't simple configuration file entries.
