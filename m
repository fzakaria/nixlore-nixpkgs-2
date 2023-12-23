From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start VLC on Wayland
Date: Sat, 23 Dec 2023 08:52:54 +0000
Message-ID: <155092.c1868245142@nixpkgs.nixlore.dev>
In-Reply-To: <155092@nixpkgs.nixlore.dev>
References: <155092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155092#issuecomment-1868245142
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "use $DISPLAY if set, $QT_QPA_PLATFORM be damned" behavior is apparently just what QT does, and is not specific to VLC
