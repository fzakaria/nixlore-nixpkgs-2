From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncplay: fix xcb plugin issue
Date: Tue, 04 Apr 2023 19:51:03 +0000
Message-ID: <220767.c1496510767@nixpkgs.nixlore.dev>
In-Reply-To: <220767@nixpkgs.nixlore.dev>
References: <220767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220767#issuecomment-1496510767
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that the error you're running into is wayland-specific, and syncplay launches fine without this on X.

Now I'm confused, because I'm running into this on an Xorg session with `bspwm`... but if it solves something for others, I guess that works too!
