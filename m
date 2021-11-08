From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj: 8.1.1 -> 8.2.0
Date: Mon, 08 Nov 2021 22:39:06 +0000
Message-ID: <144544.c963639366@nixpkgs.nixlore.dev>
In-Reply-To: <144544@nixpkgs.nixlore.dev>
References: <144544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144544#issuecomment-963639366
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this might break `pyproj` on darwin (tested macos 10.15)

edit: and possibly `merkaartor` too
