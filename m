From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 108: racket-7.9: 1 advisory [7.5]
Date: Sun, 13 Oct 2024 06:52:26 +0000
Message-ID: <147903.c2408851217@nixpkgs.nixlore.dev>
In-Reply-To: <147903@nixpkgs.nixlore.dev>
References: <147903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147903#issuecomment-2408851217
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if we should drop this package. It has a total of one usage by a project with a fairly dead (~3 years of no activity) upstream:

https://github.com/NixOS/nixpkgs/blob/7af6b797ea7cd82fe853c015172e318050ebd3fc/pkgs/applications/graphics/fluxus/default.nix#L17
