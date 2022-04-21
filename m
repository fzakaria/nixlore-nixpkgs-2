From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jesec-rtorrent: 0.9.8-r15 -> 0.9.8-r16
Date: Thu, 21 Apr 2022 22:29:33 +0000
Message-ID: <169236.c1105823483@nixpkgs.nixlore.dev>
In-Reply-To: <169236@nixpkgs.nixlore.dev>
References: <169236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169236#issuecomment-1105823483
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt 

No problems to me.

However, do not to put libtorrent inside `development/libraries/` because, well, they are not meant to be general-purpose torrent libraries...
