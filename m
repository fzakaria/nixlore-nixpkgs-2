From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry PI 3: pitft35-resistive device-tree overlay help needed
Date: Wed, 03 Feb 2021 08:43:09 +0000
Message-ID: <111012.c772337508@nixpkgs.nixlore.dev>
In-Reply-To: <111012@nixpkgs.nixlore.dev>
References: <111012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111012#issuecomment-772337508
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One question is how to pass extra parameters supported by kernel cmdline `dtoverlay=pitft35-resistive,rotate=90,speed=32000000,fps=20` to nixpkgs device tree overlay / `fdtoverlay` calls?
