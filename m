From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.tali: 40.4 -> 40.5
Date: Mon, 31 Jan 2022 07:54:25 +0000
Message-ID: <157483.c1025464014@nixpkgs.nixlore.dev>
In-Reply-To: <157483@nixpkgs.nixlore.dev>
References: <157483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157483#issuecomment-1025464014
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/tali/-/compare/40.4...40.5

Fixes build with meson-0.61 (remove positional arguments from `i18n.merge_file`).
Not part of pull request `#157350`, probably related to `#154833`. Launches.
