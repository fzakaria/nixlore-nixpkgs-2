From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mousai: Missing icons
Date: Mon, 27 Dec 2021 08:11:14 +0000
Message-ID: <150516.c1001418258@nixpkgs.nixlore.dev>
In-Reply-To: <150516@nixpkgs.nixlore.dev>
References: <150516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150516#issuecomment-1001418258
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding icon theme to `buildInputs` will not work. You need to install an icon theme globally, see https://github.com/NixOS/nixpkgs/pull/43150#issuecomment-450058333
