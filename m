From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtbase: Could not find qmake spec 'linux-g++'
Date: Sun, 14 Aug 2022 15:54:59 +0000
Message-ID: <186599.c1214405118@nixpkgs.nixlore.dev>
In-Reply-To: <186599@nixpkgs.nixlore.dev>
References: <186599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186599#issuecomment-1214405118
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the mkspecs files are already in dev output, just moved by the line before your patch.
