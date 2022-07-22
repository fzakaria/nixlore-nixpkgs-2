From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: make sure all the device nodes are created in stage1
Date: Fri, 22 Jul 2022 06:44:42 +0000
Message-ID: <179693.c1192240746@nixpkgs.nixlore.dev>
In-Reply-To: <179693@nixpkgs.nixlore.dev>
References: <179693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179693#issuecomment-1192240746
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch series is only maintained in nixpkgs these days.

Please remove the patch, reformat/rename patches according to the comment at https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/systemd/default.nix#L150-L153, and then open a new PR, targeting staging, linking to it from here.
