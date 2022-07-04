From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trackma: init at 0.8.4
Date: Mon, 04 Jul 2022 17:30:57 +0000
Message-ID: <179715.c1174025743@nixpkgs.nixlore.dev>
In-Reply-To: <179715@nixpkgs.nixlore.dev>
References: <179715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179715#issuecomment-1174025743
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just manually wrapping in preFixup. Maybe not so pretty, but works for me!

Hey @toyo-chi, sorry for taking that long to reply. Indeed, wrapping it in `preFixup` seems to solve the problem. I'm gonna push another PR fixing it soon. Thanks!

P.S. Feel free to add yourself as a maintainer to this package too. :wink:
