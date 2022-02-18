From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add xdg-utils/bin to PATH
Date: Fri, 18 Feb 2022 08:29:33 +0000
Message-ID: <160462.c1044134493@nixpkgs.nixlore.dev>
In-Reply-To: <160462@nixpkgs.nixlore.dev>
References: <160462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160462#issuecomment-1044134493
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos
>  (...) The reasoning against this change is that a lot of tools/applications depend on xdg-open and it should be installed user/systems-wide, if desired (otherwise we'll have to patch most Electron apps, etc.).

Thanks for enlightening me/us =)
Just to make sure I understood correctly, it's a reasoning based on the "ugh, that'll be so much work" rationale, rather than something else?

I'm asking to ensure I understood the reasoning correctly, instead of misinterpreting^^
