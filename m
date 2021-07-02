From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.05] sway: 1.6 -> 1.6.1, wlroots: 0.13.0 -> 0.14.0
Date: Fri, 02 Jul 2021 18:59:31 +0000
Message-ID: <128459.c873202652@nixpkgs.nixlore.dev>
In-Reply-To: <128459@nixpkgs.nixlore.dev>
References: <128459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128459#issuecomment-873202652
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the `libdrm`-update since it hasn't solved my problem (I'm currently trying out various WLR_* settings). `sway` with a newer wlroots worked fine regardless.
