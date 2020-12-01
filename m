From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: libupnp-1.12.0: 1 advisory [7.5]
Date: Tue, 01 Dec 2020 15:44:34 +0000
Message-ID: <90882.c736636224@nixpkgs.nixlore.dev>
In-Reply-To: <90882@nixpkgs.nixlore.dev>
References: <90882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90882#issuecomment-736636224
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, unfortunately not. Marvin uses the `awaiting_*` and `needs_*` labels. `ofBorg` sets a bunch of labels, for example for the rebuild count. I think it doesn't hurt much to change those manually though.

It doesn't really hurt much to change marvin's labels manually either, it can just be a bit confusing when using them to search for PRs to review.
