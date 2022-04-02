From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-control-center graphical output stops (GNOME 42)
Date: Sat, 02 Apr 2022 23:28:17 +0000
Message-ID: <166980.c1086741518@nixpkgs.nixlore.dev>
In-Reply-To: <166980@nixpkgs.nixlore.dev>
References: <166980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166980#issuecomment-1086741518
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`GSK_RENDERER=cairo gnome-control-center` fixes it for me.
