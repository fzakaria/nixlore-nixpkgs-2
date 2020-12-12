From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Plasma 5.20
Date: Sat, 12 Dec 2020 22:01:02 +0000
Message-ID: <104810.c743911293@nixpkgs.nixlore.dev>
In-Reply-To: <104810@nixpkgs.nixlore.dev>
References: <104810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104810#issuecomment-743911293
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KDED is fixed now: networks and settings are loaded at start-up. I'm now going to rebase this onto the latest changes in staging, resolve the conflicts, and re-build with the Qt updates so we can continue stabilizing.
