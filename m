From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Fri, 29 Apr 2022 18:05:53 +0000
Message-ID: <161788.c1113585108@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1113585108
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since NixOS is not perfect, the Installer also does not have to be perfect to be an improvement. So maybe we can merge it tomorrow.

Sounds good, I'll push a few last changes that fix HiDPI. Also, it's still possible to run the installer by choosing the nomodeset option when booting the installer. Not the best experience but it works. Probably a good idea to work on hardware modules down the line. But while there's definitely a lot of work to be done on UX, I think this is a good first step to making NixOS accessible to a wider audience
