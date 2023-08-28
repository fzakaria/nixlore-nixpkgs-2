From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: don't use `fortify-headers` for non-gcc compilers
Date: Mon, 28 Aug 2023 14:29:04 +0000
Message-ID: <251942.c1695803015@nixpkgs.nixlore.dev>
In-Reply-To: <251942@nixpkgs.nixlore.dev>
References: <251942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251942#issuecomment-1695803015
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this fixes pkgsMusl.thunderbird-unwrapped. Thanks for following up on this (and generally putting work into the musl toolchain) 🎉
