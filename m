From: "cirno-999" <cirno-999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] electrum: qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
Date: Tue, 26 Jan 2021 11:20:45 +0000
Message-ID: <99982.c767478182@nixpkgs.nixlore.dev>
In-Reply-To: <99982@nixpkgs.nixlore.dev>
References: <99982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99982#issuecomment-767478182
X-GitHub-Login: cirno-999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, same issue. Any workarounds? `export QT_PLUGIN_PATH=/usr/lib/qt/plugins` doesn't work
