From: "SeineEloquenz" <SeineEloquenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Sun, 26 Feb 2023 12:24:47 +0000
Message-ID: <207552.c1445348325@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1445348325
X-GitHub-Login: SeineEloquenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's probably also worth explicitly mentioning that using the `modesetting` driver still provides full hardware acceleration for graphics, video decode and basically everything else.

Maybe this is a stupid question, but why would we even want to use amdgpu instead of modesetting then?
