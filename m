From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Sun, 16 May 2021 09:47:44 +0000
Message-ID: <123046.c841793542@nixpkgs.nixlore.dev>
In-Reply-To: <123046@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#issuecomment-841793542
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fixups @erikarvstedt!

I kept the `TemporaryFileSystem`. I found that somewhere in nixpkgs (although I can’t remember where) and I like it quite a bit because it also hides `/etc` and the likes.
