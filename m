From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-tweaks: 40.0 -> 40.10
Date: Sun, 06 Mar 2022 06:22:12 +0000
Message-ID: <162938.r901036027@nixpkgs.nixlore.dev>
In-Reply-To: <162938@nixpkgs.nixlore.dev>
References: <162938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162938#pullrequestreview-901036027
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://gitlab.gnome.org/GNOME/gnome-tweaks/-/compare/40.0...40.10

The only non-translation changes are:

- Fix build with meson 0.61: [`5c8ba988`](https://gitlab.gnome.org/GNOME/gnome-tweaks/-/commit/5c8ba9881c876d1c5620e36dbbeb5f031b95fa38)
- Use `HEAD` instead of `master` in GNOME Extensions link: [`3479c512`](https://gitlab.gnome.org/GNOME/gnome-tweaks/-/commit/3479c5128a3f5bf47834f903ea32f633e3ff8200) + [`a039a708`](https://gitlab.gnome.org/GNOME/gnome-tweaks/-/commit/a039a708e033c68716ec4e8643e04c8c09c19c1d)

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
