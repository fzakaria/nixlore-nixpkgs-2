From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 40: GDM now works and one can log in
Date: Wed, 07 Apr 2021 10:40:52 +0000
Message-ID: <118688.c814807479@nixpkgs.nixlore.dev>
In-Reply-To: <118688@nixpkgs.nixlore.dev>
References: <118688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118688#issuecomment-814807479
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for cc'ing me, lately ofborg have not been doing that for some reason.

The revert of the commit is just a stop gap until we investigate what components should have the PATH set. Your solution might be more suitable in the long term.
