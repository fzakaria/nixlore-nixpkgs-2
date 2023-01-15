From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gtk*: look for config files in /etc/
Date: Sun, 15 Jan 2023 06:02:22 +0000
Message-ID: <210824.c1383065272@nixpkgs.nixlore.dev>
In-Reply-To: <210824@nixpkgs.nixlore.dev>
References: <210824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210824#issuecomment-1383065272
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be obvious to GTK folks, but why is this change something we want? (Also: there are some changes here that probably can be split into different commits, or removed entirely, like the version interpolation.)

And was this tested at all, even if on master?
