From: "cdunster" <cdunster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Wed, 10 Nov 2021 09:57:02 +0000
Message-ID: <144779.c964970618@nixpkgs.nixlore.dev>
In-Reply-To: <144779@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#issuecomment-964970618
X-GitHub-Login: cdunster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'm very new to Nix but I'm currently trying to move my dev environment over to use Nix packages. However, I need meson ~v0.59.1 which is how I came across this PR. I thought it would just be a matter of changing the version in the `buildPythonApplication` section but there is a lot more to it. Do you mind explaining why? Is it because other packages depend on meson? Just trying to learn more about Nix, thanks :slightly_smiling_face:.

Also, is there anything I can do to help with this PR?
