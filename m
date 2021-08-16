From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: fix qt5 selection, cleanup
Date: Mon, 16 Aug 2021 07:45:14 +0000
Message-ID: <132860.c899296759@nixpkgs.nixlore.dev>
In-Reply-To: <132860@nixpkgs.nixlore.dev>
References: <132860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132860#issuecomment-899296759
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to this https://github.com/NixOS/nixpkgs/issues/131963#issuecomment-899132129, this PR fixes telegram startup when `QT_QPA_PLATFORMTHEME=gtk` is used. If that's the case, should it be back-ported to 21.05?
