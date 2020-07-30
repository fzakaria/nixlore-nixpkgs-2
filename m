From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.notifymuch: Init at 0.1
Date: Thu, 30 Jul 2020 18:23:17 +0000
Message-ID: <92797.c666580803@nixpkgs.nixlore.dev>
In-Reply-To: <92797@nixpkgs.nixlore.dev>
References: <92797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92797#issuecomment-666580803
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I marked it linux only because I haven't tested it on mac. I can only assume that since it's very much tied to gobject/gtk libnotify this wouldn't work on mac, which uses its own notification thingy
