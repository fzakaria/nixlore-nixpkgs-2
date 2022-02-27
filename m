From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fragments: 1.5 -> 2.0.2
Date: Sun, 27 Feb 2022 23:19:32 +0000
Message-ID: <158706.c1053717998@nixpkgs.nixlore.dev>
In-Reply-To: <158706@nixpkgs.nixlore.dev>
References: <158706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158706#issuecomment-1053717998
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing that needs to happen here is a [patched](https://gitlab.gnome.org/World/Fragments/-/issues/142#note_1389836) version of transmission. Otherwise each run of `fragments` will leave a transmission-daemon hanging around.
> 
> Otherwise this seems to be working nicely.

Patch is applied and seems to work.
