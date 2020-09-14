From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] python3Packages.python-snap7: init 0.11
Date: Mon, 14 Sep 2020 04:15:55 +0000
Message-ID: <97924.c691800235@nixpkgs.nixlore.dev>
In-Reply-To: <97924@nixpkgs.nixlore.dev>
References: <97924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97924#issuecomment-691800235
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "stable" portion of a release channel refers to the version remaining stable. New package additions aren't really appropriate candidates. Generally backports are reserved for security updates, or updating programs which don't work without the updates. ZHF is a period to stabilize currently failing builds.
