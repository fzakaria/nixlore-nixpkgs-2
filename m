From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-settings-daemon338: fix build with meson 0.61
Date: Wed, 16 Mar 2022 02:53:07 +0000
Message-ID: <164266.c1068677630@nixpkgs.nixlore.dev>
In-Reply-To: <164266@nixpkgs.nixlore.dev>
References: <164266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164266#issuecomment-1068677630
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mesonbuild/meson/pull/9445/commits/022c0357ae4cd6c1d7e9a0f3a2672ba410a71fa2 applies for me and built gnome.gnome-settings-daemon338 without the fix in this PR (I have a separate `meson_0_61` package in my local branch).
