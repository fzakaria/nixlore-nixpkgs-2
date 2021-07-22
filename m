From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-21.05] tdesktop: 2.7.5 -> 2.8.0 -> 2.8.1 -> 2.8.3 -> 2.8.4 -> 2.8.11
Date: Thu, 22 Jul 2021 16:14:19 +0000
Message-ID: <128484.c885038902@nixpkgs.nixlore.dev>
In-Reply-To: <128484@nixpkgs.nixlore.dev>
References: <128484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128484#issuecomment-885038902
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does not build
> 
> ```
> ninja: error: 'cmake/external/jemalloc/jemalloc-prefix/src/jemalloc/lib/libjemalloc.a', needed by 'Telegram/codegen/codegen/lang/codegen_lang', missing and no known rule to make it
> ```

Where do you see this?
