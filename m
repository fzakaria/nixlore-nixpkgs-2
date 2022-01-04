From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add systemWide option
Date: Tue, 04 Jan 2022 15:13:07 +0000
Message-ID: <153426.c1004894430@nixpkgs.nixlore.dev>
In-Reply-To: <153426@nixpkgs.nixlore.dev>
References: <153426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153426#issuecomment-1004894430
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  do want to use a dedicated group after all

I'm interpreting the :+1: as a _yes, we want_ :) so I'm going to do that and add `audio` and `video` to `pipewire`'s `extraGroups`...
