From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsStatic` shouldn't imply musl.
Date: Mon, 17 Oct 2022 03:16:51 +0000
Message-ID: <196329.c1280221685@nixpkgs.nixlore.dev>
In-Reply-To: <196329@nixpkgs.nixlore.dev>
References: <196329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196329#issuecomment-1280221685
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any language discouraging static linking in the libc manual. The caveats of static linking mentioned in that stackoverflow post are noted, but they aren't major IMO and don't seem like showstoppers for someone desiring a static distribution.
