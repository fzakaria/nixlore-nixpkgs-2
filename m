From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible (?) to customise DBus system config
Date: Sun, 11 Oct 2020 17:03:32 +0000
Message-ID: <100205.c706735345@nixpkgs.nixlore.dev>
In-Reply-To: <100205@nixpkgs.nixlore.dev>
References: <100205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100205#issuecomment-706735345
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m sorry, maybe I didn’t make it clear. The problem I am talking about here is not some sort of DBus misconfiguration.
Currently, as far as I can tell, it is just impossible to place any additional file into `/etc/dbus-1/` due to how this directory is created.
