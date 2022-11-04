From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 9.0.0 -> 10.0.1
Date: Fri, 04 Nov 2022 12:09:20 +0000
Message-ID: <198805.c1303363221@nixpkgs.nixlore.dev>
In-Reply-To: <198805@nixpkgs.nixlore.dev>
References: <198805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198805#issuecomment-1303363221
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On another note: Should we look into splitting the components into dedicated outputs? Maybe in a separate PR, but I'd like to know what you think of that.

Yeah, this seems like a good idea. Are you thinking that most of the current `enableFoo` options become distinct outputs?
