From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: 0.107.32 -> 0.107.34
Date: Tue, 04 Jul 2023 20:00:45 +0000
Message-ID: <241520.c1620670031@nixpkgs.nixlore.dev>
In-Reply-To: <241520@nixpkgs.nixlore.dev>
References: <241520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241520#issuecomment-1620670031
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update needs changes to the `services.adguardhome` module <https://github.com/AdguardTeam/AdGuardHome/releases/tag/v0.107.33> or at least set the schema version to `20` so it gets migrated correctly.
