From: "kangaroo" <kangaroo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11/hardware/libinput: enable by default
Date: Thu, 18 May 2023 14:42:45 +0000
Message-ID: <231293.c1553170410@nixpkgs.nixlore.dev>
In-Reply-To: <231293@nixpkgs.nixlore.dev>
References: <231293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231293#issuecomment-1553170410
X-GitHub-Login: kangaroo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A minimal headless configuration. It can proceed with `services.xserver.libinput.enable = false;`, but it breaks a previously working configuration.
