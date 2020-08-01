From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't switch panes away from processes in GNOME system monitor
Date: Sat, 01 Aug 2020 12:15:01 +0000
Message-ID: <94406.c667522521@nixpkgs.nixlore.dev>
In-Reply-To: <94406@nixpkgs.nixlore.dev>
References: <94406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94406#issuecomment-667522521
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you'll probably have to enable `programs.dconf.enable = true;` in you system config.
