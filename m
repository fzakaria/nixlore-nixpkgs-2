From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-lua: reveal bin name z to z.lua
Date: Sun, 23 Aug 2020 12:41:46 +0000
Message-ID: <96081.c678769689@nixpkgs.nixlore.dev>
In-Reply-To: <96081@nixpkgs.nixlore.dev>
References: <96081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96081#issuecomment-678769689
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a breaking change, especially considering this package existed for quite a while. It makes sense, but I think `z` should still exist (maybe as a symlink to `z.lua`).
