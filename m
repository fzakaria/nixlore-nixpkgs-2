From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run `getcap` in steam-run (symbol lookup error: getcap: undefined symbol: cap_get_nsowner)
Date: Thu, 30 Jul 2020 16:59:32 +0000
Message-ID: <92795.c666525442@nixpkgs.nixlore.dev>
In-Reply-To: <92795@nixpkgs.nixlore.dev>
References: <92795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92795#issuecomment-666525442
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which are those "other things" your patch breaks?

I was just referring to `~/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrcompositor-launcher: error while loading shared libraries: libcap.so.2: cannot open shared object file: No such file or directory`
