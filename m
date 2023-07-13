From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Systemd stage 1 assert initrd commands are empty
Date: Thu, 13 Jul 2023 20:22:27 +0000
Message-ID: <227633.c1634853578@nixpkgs.nixlore.dev>
In-Reply-To: <227633@nixpkgs.nixlore.dev>
References: <227633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227633#issuecomment-1634853578
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann do you know if `boot.initrd.extraUdevRulesCommands` needs to be added to the assertion here or not?
