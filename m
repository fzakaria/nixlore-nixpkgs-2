From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsx86Darwin: init
Date: Mon, 17 Oct 2022 23:30:13 +0000
Message-ID: <161657.c1281627375@nixpkgs.nixlore.dev>
In-Reply-To: <161657@nixpkgs.nixlore.dev>
References: <161657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161657#issuecomment-1281627375
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh cool sorry, I misunderstood, I thought the individual packages would be aarch64 where possible but fall back to x86_64 when the package was broken or unavailable on aarch64. No worries then, if it's not mixed arch then that avoids a lot of complexity, and is easier both to use and work on!
