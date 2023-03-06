From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qt6.wrapQtAppsHook` doesn't add `qtwayland` to `QT_PLUGIN_PATH`
Date: Mon, 06 Mar 2023 01:16:46 +0000
Message-ID: <219724.c1455285694@nixpkgs.nixlore.dev>
In-Reply-To: <219724@nixpkgs.nixlore.dev>
References: <219724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219724#issuecomment-1455285694
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the intended behavior, see motivation in: https://github.com/NixOS/nixpkgs/pull/174946
