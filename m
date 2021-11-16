From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88xxau-aircrack: fix build for linux 5.15
Date: Tue, 16 Nov 2021 00:59:37 +0000
Message-ID: <145697.c969562677@nixpkgs.nixlore.dev>
In-Reply-To: <145697@nixpkgs.nixlore.dev>
References: <145697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145697#issuecomment-969562677
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nixinator @tomberek 

Thankfully, I've been testing my Intel wireless card by using the NixOS Hardware Certification test suite. Looks like it passed on 5.14.15.

![nixos-hardware-certification](https://user-images.githubusercontent.com/26458780/141876437-789121a6-6fe7-4901-bfc6-0ed8188802bc.png)
