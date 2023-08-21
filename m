From: "Tofixrs" <Tofixrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cant mount a ntfs drive in thunar with boot.supportedFileSystems = ["nfts"]; enabled
Date: Mon, 21 Aug 2023 07:54:11 +0000
Message-ID: <243234.c1685832082@nixpkgs.nixlore.dev>
In-Reply-To: <243234@nixpkgs.nixlore.dev>
References: <243234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243234#issuecomment-1685832082
X-GitHub-Login: Tofixrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

finnaly figured out what the issue was
nothing related to nixos just the weird way that the drive was formatted under windows so it works now
