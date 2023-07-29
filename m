From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd shutdownRamfs: Fix infinite shutdown loop
Date: Sat, 29 Jul 2023 17:57:52 +0000
Message-ID: <246082.c1656807788@nixpkgs.nixlore.dev>
In-Reply-To: <246082@nixpkgs.nixlore.dev>
References: <246082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246082#issuecomment-1656807788
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test systemd-shutdown systemd-initrd-shutdown
