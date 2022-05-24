From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Tue, 24 May 2022 13:56:23 +0000
Message-ID: <169296.c1135963219@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1135963219
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `"--set QT_XKB_CONFIG_ROOT ${xkeyboard_config}"`

What about  `"--set QT_XKB_CONFIG_ROOT ${xkeyboard_config}/share/X11/xkb"`
