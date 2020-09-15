From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ihatemoney: disable sandbox unfriendly tests
Date: Tue, 15 Sep 2020 21:05:57 +0000
Message-ID: <98060.c692979220@nixpkgs.nixlore.dev>
In-Reply-To: <98060@nixpkgs.nixlore.dev>
References: <98060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98060#issuecomment-692979220
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The regression is due to a7b5b18ab92 python: dnspython: 1.16.0 -> 2.0.0
