From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Thu, 30 Dec 2021 01:38:51 +0000
Message-ID: <146795.c1002837040@nixpkgs.nixlore.dev>
In-Reply-To: <146795@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#issuecomment-1002837040
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess `systemPackages = [ pkgs.tetrd ];` will not find `opt/Tetrd/bin/tetrd` without dropping the `opt/Tetrd/` part.

Yes, I currently use it by using the .desktop file.
