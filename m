From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hal-hardware-analyzer: 3.2.6 -> 3.3.0
Date: Sat, 30 Oct 2021 15:35:34 +0000
Message-ID: <143764.c955341303@nixpkgs.nixlore.dev>
In-Reply-To: <143764@nixpkgs.nixlore.dev>
References: <143764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143764#issuecomment-955341303
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird.. `wrapQtAppsHook` isn't doing its job on macos. Looks like it hasn't been for a while.
