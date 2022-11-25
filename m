From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mastodon default settings not sensibly usable, mastodon not a login user
Date: Fri, 25 Nov 2022 17:04:59 +0000
Message-ID: <199029.c1327720707@nixpkgs.nixlore.dev>
In-Reply-To: <199029@nixpkgs.nixlore.dev>
References: <199029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199029#issuecomment-1327720707
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a hack in the nixos nextcloud-occ script that automatically sudoes if called by a different user. This could be adapted to tootctl I think.
