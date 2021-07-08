From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fcitx5 doesn't work on GNOME Wayland
Date: Thu, 08 Jul 2021 08:30:46 +0000
Message-ID: <129442.c876243597@nixpkgs.nixlore.dev>
In-Reply-To: <129442@nixpkgs.nixlore.dev>
References: <129442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129442#issuecomment-876243597
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to let wayland use set-environment rather than move them into sessionvariables because there are other variables besides ones for inputmethods. Is there a startup script for wayland  like xprofile?
