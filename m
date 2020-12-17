From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notcurses: init at 2.1.0
Date: Thu, 17 Dec 2020 17:27:24 +0000
Message-ID: <106993.c747583719@nixpkgs.nixlore.dev>
In-Reply-To: <106993@nixpkgs.nixlore.dev>
References: <106993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106993#issuecomment-747583719
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 08:58 17.12.20, xaverdh wrote:
> Really interesting project!
> Should this be split into a `dev` output for the library part and `bin` for the binaries maybe?

We could probably do that even thought I do not see much of a benefit
(yet). It is mostly being used as library (I suppose?) and the binaries
are mostly examples? Either way works for me.
