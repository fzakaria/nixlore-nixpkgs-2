From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onlyoffice-bin: Fail to start on Wayland, could not load plugin "wayland-egl"
Date: Mon, 28 Jun 2021 12:44:21 +0000
Message-ID: <128485.c869652511@nixpkgs.nixlore.dev>
In-Reply-To: <128485@nixpkgs.nixlore.dev>
References: <128485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128485#issuecomment-869652511
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As already suspected, OnlyOffice does not support Wayland at this point. Here is the upstream bug: https://github.com/ONLYOFFICE/DesktopEditors/issues/382
