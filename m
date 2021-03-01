From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add remacs 0.1
Date: Mon, 01 Mar 2021 04:29:46 +0000
Message-ID: <114606.c787627702@nixpkgs.nixlore.dev>
In-Reply-To: <114606@nixpkgs.nixlore.dev>
References: <114606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114606#issuecomment-787627702
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last I looked at it, it seemed remacs development had stalled and the project might be dying, so it's probably not appropriate to include in nixpkgs proper (perhaps use NUR).  If you're interested for the Rust portion that's fine, but if you're looking for just some newer / faster / better emacs, we do have [gccemacs packaged](https://github.com/NixOS/nixpkgs/issues/87400) in the community overlays.
