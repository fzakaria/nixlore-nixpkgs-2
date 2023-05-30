From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 253.3 -> 253.5
Date: Tue, 30 May 2023 15:51:12 +0000
Message-ID: <229610.c1568678040@nixpkgs.nixlore.dev>
In-Reply-To: <229610@nixpkgs.nixlore.dev>
References: <229610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229610#issuecomment-1568678040
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone confirm or not confirm that the systemd EFI read bug was fixed or not? We are close to the release and I wish we don't have people booting broken systems with systemd-boot. :)

If not, maybe we should patch it ourselves waiting for the systemd stable backport.
