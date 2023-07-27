From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gst_all_1.*,python3Packages.gst-python: 1.22.4 -> 1.22.5
Date: Thu, 27 Jul 2023 20:07:18 +0000
Message-ID: <245736.c1654483973@nixpkgs.nixlore.dev>
In-Reply-To: <245736@nixpkgs.nixlore.dev>
References: <245736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245736#issuecomment-1654483973
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I _think_ the only security-relevant one is `gst-plugins-ugly`

That is correct, yep! The only security fix was in the ugly plugin set (for the realmedia transcoding stuff)
