From: "equill" <equill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotwell: 0.31.3 -> 0.30.14
Date: Thu, 23 Dec 2021 13:51:40 +0000
Message-ID: <141605.c1000319333@nixpkgs.nixlore.dev>
In-Reply-To: <141605@nixpkgs.nixlore.dev>
References: <141605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141605#issuecomment-1000319333
X-GitHub-Login: equill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue as @regnat and @xunam - I'm comfortable enough with SQL to mess with that db, but I still need to figure out _what_ changes to make in order to downgrade it. I'd *really* rather not have to re-import and re-tag everything.

The docs (https://wiki.gnome.org/Apps/Shotwell/Architecture/Database) talk about the thinking behind the db design, but give no details. I'll be happy to work with other people to figure this out.
