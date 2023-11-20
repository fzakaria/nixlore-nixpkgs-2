From: "Inkbottle007" <Inkbottle007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-5217 (libvpx heap buffer overflow) tracking
Date: Mon, 20 Nov 2023 19:03:56 +0000
Message-ID: <258048.c1819640349@nixpkgs.nixlore.dev>
In-Reply-To: <258048@nixpkgs.nixlore.dev>
References: <258048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258048#issuecomment-1819640349
X-GitHub-Login: Inkbottle007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, for those interested, I managed to package Zotero 7 built from source in https://github.com/camillemndn/nixos-config/tree/main/pkgs/applications/office/zotero, but I could not upstream it since it is based on Firefox 102 which is already deprecated...

Good job building Zotero 7 from source. Zotero seems like a Heath Robinson machine and the only way to distribute is is through its prebuilt which is what the Zotero 6 nixos package is doing I understand. I don't know why they need to vendor Firefox but that's another story.
