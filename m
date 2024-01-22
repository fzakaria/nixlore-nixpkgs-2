From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lock-handler: init with corresponding package at 2.4.2
Date: Mon, 22 Jan 2024 02:27:55 +0000
Message-ID: <259196.c1902943060@nixpkgs.nixlore.dev>
In-Reply-To: <259196@nixpkgs.nixlore.dev>
References: <259196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259196#issuecomment-1902943060
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why aren't we just using the systemd unit files from the package source? Why are we duplicating them in nixos options?
