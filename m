From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] GNOME: more updates
Date: Fri, 15 Oct 2021 18:13:34 +0000
Message-ID: <141693.c944500552@nixpkgs.nixlore.dev>
In-Reply-To: <141693@nixpkgs.nixlore.dev>
References: <141693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141693#issuecomment-944500552
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for debuging the issue some people have been expriencing with GNOME Tracker. Would it be possible to include a patch of the suggestion you made upstream?

I can build by disabling the checks on tracker but since `webkitgtk` depends on tracker I end up rebuilding that a lot. UnU

https://gitlab.gnome.org/GNOME/tracker/-/issues/332
