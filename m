From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: remove
Date: Tue, 11 Jan 2022 20:12:02 +0000
Message-ID: <105951.c1010322814@nixpkgs.nixlore.dev>
In-Reply-To: <105951@nixpkgs.nixlore.dev>
References: <105951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105951#issuecomment-1010322814
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, if they make it so that you can import external resources, but it was annoying to have to checkout ~1GB of sources and dependencies for what should be ~4-12MB of source.
> 
> https://github.com/microsoft/onnxruntime/blob/master/.gitmodules

Very true. Your Nix expressions still work to build it though, even the latest version. Will look into reviving this when I get chance. Maybe things have improved.
