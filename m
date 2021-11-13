From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: fix under KDE wayland
Date: Sat, 13 Nov 2021 20:21:47 +0000
Message-ID: <145777.c968130511@nixpkgs.nixlore.dev>
In-Reply-To: <145777@nixpkgs.nixlore.dev>
References: <145777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145777#issuecomment-968130511
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Screenshot shortcut now works. It still takes a couple of seconds to actually respond to the key press but at least cropping is pretty much instant, unlike with Spectacle. Having two monitors seems to confuse flameshot greatly but that seems to be a known upstream issue. (flameshot-org/flameshot#1386)
