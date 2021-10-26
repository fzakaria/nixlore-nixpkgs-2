From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clutter: enable wayland compositor
Date: Tue, 26 Oct 2021 14:43:01 +0000
Message-ID: <142214.c952012284@nixpkgs.nixlore.dev>
In-Reply-To: <142214@nixpkgs.nixlore.dev>
References: <142214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142214#issuecomment-952012284
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure this is not enabled by default? Cheese and Totem run as native Wayland apps even without this.

Interesting.. I experienced issues while I tested `jami-client-gnome` that I can't reproduce now.. I still think there's value in enabling the experimental Wayland compositor, but that can be debated.
