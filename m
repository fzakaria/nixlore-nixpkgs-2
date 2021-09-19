From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove @sdll from maintainers
Date: Sun, 19 Sep 2021 20:27:41 +0000
Message-ID: <138388.c922532125@nixpkgs.nixlore.dev>
In-Reply-To: <138388@nixpkgs.nixlore.dev>
References: <138388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138388#issuecomment-922532125
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think its a good thing to add checks to enforce styling guidelines, but changing mkDerivation for this is probably not worth it

maybe we can have some kind of style lints in ofborg to make sure that at least new packages does it
