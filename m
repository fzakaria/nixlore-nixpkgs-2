From: "juliosueiras" <juliosueiras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wled: 0.4.4 -> 0.5.0
Date: Mon, 14 Jun 2021 20:06:15 +0000
Message-ID: <126319.c860958134@nixpkgs.nixlore.dev>
In-Reply-To: <126319@nixpkgs.nixlore.dev>
References: <126319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126319#issuecomment-860958134
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is part of the issue I have with the way it is distributed by this project. It gives the user the idea of running Home Assistant, however, at this point, it is known not to be a full Home Assistant and the end-user may run into surprises. In the end, they will knock on the door of Home Assistant and the integration maintainers.

just want to point out, that for home-assistant when running in nixos, it need the user to define very detail of which component they want to use and config outline, since the main purpose being to be able to have full grasp of the system, and most nixos users(as far I am aware) know there will be surprises, since that is the nature of the tool/distro and generally will seek to fix it/troubleshoot themself
