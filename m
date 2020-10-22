From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser doesn't start
Date: Thu, 22 Oct 2020 23:14:20 +0000
Message-ID: <101186.c714812302@nixpkgs.nixlore.dev>
In-Reply-To: <101186@nixpkgs.nixlore.dev>
References: <101186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101186#issuecomment-714812302
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @IvarWithoutBones Does the workaround function for you as well? export QT_XCB_GL_INTEGRATION=none 
Do you also get some pages rendered weirdly?

It does, the application starts now. Have not found any broken pages yet.

> @IvarWithoutBones @piotr-szegda Die you try to upgrade to the new nixos-unstable already?

I did. With my users channel being `nixpkgs-unstable`, and my system channel being `nixos-unstable`. The error seems to be exactly the same as before, I've rebooted already as well.
