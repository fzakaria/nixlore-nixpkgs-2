From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.15 -> 0.3.16
Date: Sun, 22 Nov 2020 14:02:38 +0000
Message-ID: <104553.c731753074@nixpkgs.nixlore.dev>
In-Reply-To: <104553@nixpkgs.nixlore.dev>
References: <104553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104553#issuecomment-731753074
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the preferred way to generate patches for nixpkgs?

I just clone the repo, change something and then do `git diff > foo.patch`. Others prefer using quilt but I haven’t figured that out yet.
