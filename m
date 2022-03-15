From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-settings-daemon338: fix build with meson 0.61
Date: Tue, 15 Mar 2022 16:20:27 +0000
Message-ID: <164266.c1068183961@nixpkgs.nixlore.dev>
In-Reply-To: <164266@nixpkgs.nixlore.dev>
References: <164266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164266#issuecomment-1068183961
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, you have done quite a loot of good work here, the changes look good.

Personally, I would be too lazy for that and just revert the Meson commit that adds strictness until GNOME 42 is available.
