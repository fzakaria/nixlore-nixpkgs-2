From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: build from source
Date: Sat, 09 Jul 2022 15:57:19 +0000
Message-ID: <180798.c1179565884@nixpkgs.nixlore.dev>
In-Reply-To: <180798@nixpkgs.nixlore.dev>
References: <180798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180798#issuecomment-1179565884
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ERRO[0007] Could not find `index.html` template          error="open index.html: file does not exist" requestId=nyx/r0OiTXJ8Ai-000002

As expected, we also need a source build for the web components.
