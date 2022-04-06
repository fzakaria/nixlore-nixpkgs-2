From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron,google-chrome: Ozone/Wayland is broken
Date: Wed, 06 Apr 2022 17:51:39 +0000
Message-ID: <158175.c1090560175@nixpkgs.nixlore.dev>
In-Reply-To: <158175@nixpkgs.nixlore.dev>
References: <158175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158175#issuecomment-1090560175
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only additional change would be to backport the fix to earlier electrons, but probably better to get those packages which depend on old electron upgraded.
