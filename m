From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Thu, 30 Dec 2021 04:56:48 +0000
Message-ID: <144779.c1002873344@nixpkgs.nixlore.dev>
In-Reply-To: <144779@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#issuecomment-1002873344
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #150486 added support for multiple meson versions, do we want to continue supporting that and have this PR just change the default? It could be helpful to have multiple meson versions; we might find some packages have upstream issues with meson 0.60+.
