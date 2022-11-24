From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: include upstream udev rules
Date: Thu, 24 Nov 2022 21:37:27 +0000
Message-ID: <198823.c1326850645@nixpkgs.nixlore.dev>
In-Reply-To: <198823@nixpkgs.nixlore.dev>
References: <198823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198823#issuecomment-1326850645
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxalica out of curiosity, what GPU driver are you using? I'm using `amdgpu`, and the console font is **not** preserved after the driver is loaded, with or without the upstream udev rules.
