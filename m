From: "MeTheFlea" <MeTheFlea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run: Could not load the Qt platform plugin "xcb" in "" even though it was found.
Date: Tue, 20 Jun 2023 20:32:08 +0000
Message-ID: <238820.c1599455962@nixpkgs.nixlore.dev>
In-Reply-To: <238820@nixpkgs.nixlore.dev>
References: <238820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238820#issuecomment-1599455962
X-GitHub-Login: MeTheFlea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using a non-plasma DE I guess the newer Qt version is not even in the QT_PLUGIN_PATH so then the AppImage works - am I assuming that correctly?
