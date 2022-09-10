From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud23: 23.0.8 -> 23.0.9, nextcloud24: 24.0.4 -> 24.0.5
Date: Sat, 10 Sep 2022 10:08:56 +0000
Message-ID: <190646.c1242692233@nixpkgs.nixlore.dev>
In-Reply-To: <190646@nixpkgs.nixlore.dev>
References: <190646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190646#issuecomment-1242692233
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I managed to fix the test by reverting https://github.com/nextcloud/server/pull/33513/commits locally.
Will try to find out later what's exactly wrong with the patch (or - well - our packaging/module).
