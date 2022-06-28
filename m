From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit: enable build on aarch64-linux for versions 11.0+
Date: Tue, 28 Jun 2022 19:23:46 +0000
Message-ID: <158350.c1169138989@nixpkgs.nixlore.dev>
In-Reply-To: <158350@nixpkgs.nixlore.dev>
References: <158350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158350#issuecomment-1169138989
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have access to a Jetson board which would benefit from this work. Would love to see it move forward.

@mikepurvis I think one would have to put together a new PR, either using `linux-sbsa` tarballs, or maybe using `linux-aarch64` [deb's](https://repo.download.nvidia.com/jetson/). I'm still interested too, but haven't the capacity to act

FYI: [matrix](https://matrix.to/#/#cuda:nixos.org) could be one more place to speculate on how to about this
