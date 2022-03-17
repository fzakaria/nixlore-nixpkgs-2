From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-settings-daemon338: fix build with meson 0.61
Date: Thu, 17 Mar 2022 04:58:15 +0000
Message-ID: <164266.c1070327078@nixpkgs.nixlore.dev>
In-Reply-To: <164266@nixpkgs.nixlore.dev>
References: <164266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164266#issuecomment-1070327078
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided I will still merge this in a few hours unless objections. Pantheon 7 is not likely going to happen in NixOS 22.05 and I really have no idea when we can get rid of mutter338/gsd338 (https://github.com/elementary/gala/issues/1326) and https://github.com/mesonbuild/meson/commit/022c0357ae4cd6c1d7e9a0f3a2672ba410a71fa2 eventually has to be removed from the patch set. :sweat:
