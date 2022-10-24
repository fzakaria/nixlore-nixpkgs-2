From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 15.4.2 -> 15.5.0
Date: Mon, 24 Oct 2022 08:49:42 +0000
Message-ID: <197470.r1152775835@nixpkgs.nixlore.dev>
In-Reply-To: <197470@nixpkgs.nixlore.dev>
References: <197470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197470#pullrequestreview-1152775835
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for trying to fix the `attr_encrypted` dependency issue. :heart: 

I think the `update-pg.patch` can be removed again since they have bumped that dependency to 1.4.3.
