From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Bitfocus Companion
Date: Mon, 22 Apr 2024 10:34:59 +0000
Message-ID: <232941.c2069052742@nixpkgs.nixlore.dev>
In-Reply-To: <232941@nixpkgs.nixlore.dev>
References: <232941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232941#issuecomment-2069052742
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK the aur package installs as headless only, so I wouldn't mind if the NixOS one does as well.
The only thing that would be nice to have is a module that starts companion via a service and has a config option to define the directory where development companion-modules are. I believe the companionship-pi could serve as reference here.
