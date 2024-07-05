From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn3 won't work with glib:2-2.76 or superior
Date: Fri, 05 Jul 2024 20:10:48 +0000
Message-ID: <235986.c2211365440@nixpkgs.nixlore.dev>
In-Reply-To: <235986@nixpkgs.nixlore.dev>
References: <235986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235986#issuecomment-2211365440
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there! Has anyone managed to change `pkgs/tools/networking/openvpn3/default.nix` for the upstream `v22_dev` which [uses Meson][1] now?

[1]: https://github.com/OpenVPN/openvpn3-linux/commit/801e621de7efbea9d80057e8d77fea83aa1f56e6
