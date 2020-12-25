From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arduino: core 1.8.12 -> 1.8.13
Date: Fri, 25 Dec 2020 00:57:15 +0000
Message-ID: <107529.c751138084@nixpkgs.nixlore.dev>
In-Reply-To: <107529@nixpkgs.nixlore.dev>
References: <107529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107529#issuecomment-751138084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107529` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- teensyduino

  3 packages built:

- arduino
- arduino-core
- ino

teensyduino
```
installing
                       Ultimate Packer for eXecutables
                          Copyright (C) 1996 - 2020
UPX 3.96        Markus Oberhumer, Laszlo Molnar & John Reiser   Jan 23rd 2020

        File size         Ratio      Format      Name
   --------------------   ------   -----------   -----------
 270962928 <-  69922796   25.81%   linux/amd64   TeensyduinoInstall.linux64

Unpacked 1 file.
Directory "/nix/store/y35c12yx0b9xj15zh5g8q7njxgdjy44f-teensyduino-1.8.13/share/arduino/" is not a supported Arduino
 Arduino versions supported: 1.8.5, 1.8.9, 1.8.11, 1.8.12
```
