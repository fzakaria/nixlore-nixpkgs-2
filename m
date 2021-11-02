From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lean-nvim: add dependencies
Date: Tue, 02 Nov 2021 23:06:01 +0000
Message-ID: <144282.c958360973@nixpkgs.nixlore.dev>
In-Reply-To: <144282@nixpkgs.nixlore.dev>
References: <144282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144282#issuecomment-958360973
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the point is that the plugin won't work at all without those dependencies, whereas it will work without the Lean language server so there's a better argument for leaving that one out.
