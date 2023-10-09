From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Advanced options
Date: Mon, 09 Oct 2023 02:02:02 +0000
Message-ID: <257300.c1752254815@nixpkgs.nixlore.dev>
In-Reply-To: <257300@nixpkgs.nixlore.dev>
References: <257300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257300#issuecomment-1752254815
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know. Is `boot.loader.grub.font` important?

It absolutely is if you're on a high-res display. Having to sit half a metre away from a big screen is not ideal, and being able to easily find the relevant setting is useful.

Personally I love the idea that all the configuration is surfaced equally, as it gives a good idea what's configurable to what degree, and where there might be room for more. As long as each option is explained in sufficient detail, what would you consider a good reason for marking something as "advanced"?
