From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtbase: Could not find qmake spec 'linux-g++'
Date: Sun, 14 Aug 2022 16:50:36 +0000
Message-ID: <186599.c1214413814@nixpkgs.nixlore.dev>
In-Reply-To: <186599@nixpkgs.nixlore.dev>
References: <186599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186599#issuecomment-1214413814
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We fixed these lines in `pkgs/development/libraries/qt-5/hooks/fix-qt-builtin-paths.sh` for qt5, time to port them to qt6.
