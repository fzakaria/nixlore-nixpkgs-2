From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] GNOME updates 2023-05-30
Date: Tue, 30 May 2023 01:58:33 +0000
Message-ID: <234906.c1567663979@nixpkgs.nixlore.dev>
In-Reply-To: <234906@nixpkgs.nixlore.dev>
References: <234906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234906#issuecomment-1567663979
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I postponed the nautilus bump which has [an known issue](https://gitlab.gnome.org/GNOME/nautilus/-/issues/2980) and requires a [unreleased GTK4 patch](https://gitlab.gnome.org/GNOME/gtk/-/commit/dc306aec2802ae4365a3e50ce6a138c0e113e31c), hopefully new gtk4 release can happen soon (or I might patch that when a number of distro did that).
