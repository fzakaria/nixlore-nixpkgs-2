From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AX200 Bluetooth doesn't work on NixOS
Date: Wed, 27 Jan 2021 07:52:18 +0000
Message-ID: <93452.c768104096@nixpkgs.nixlore.dev>
In-Reply-To: <93452@nixpkgs.nixlore.dev>
References: <93452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93452#issuecomment-768104096
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still facing this on linuxPackages_latest - wifi works with no additional set up, but bluetooth isn't detected. Using a PCIe card with ax200


```
[nix-shell:~]$ uname -r
5.9.16
```
