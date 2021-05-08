From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquidctl: 1.5.1 -> 1.6.1; fix build and polish package a bit
Date: Sat, 08 May 2021 20:23:35 +0000
Message-ID: <121402.r655019752@nixpkgs.nixlore.dev>
In-Reply-To: <121402@nixpkgs.nixlore.dev>
References: <121402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121402#pullrequestreview-655019752
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 121402 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  2 packages marked as broken and skipped:

- libsForQt512.powerdevil
- libsForQt514.powerdevil    11 packages built:

- clight
- clightd
- ddcui
- ddcutil
- enlightenment.enlightenment
- i2c-tools
- libsForQt5.powerdevil (libsForQt515.powerdevil ,plasma5Packages.powerdevil)
- liquidctl (python38Packages.liquidctl)
- python38Packages.i2c-tools
- python39Packages.i2c-tools
- python39Packages.liquidctl

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
