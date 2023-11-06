From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatall: init at 1.54.83
Date: Mon, 06 Nov 2023 08:23:18 +0000
Message-ID: <254797.r1714466346@nixpkgs.nixlore.dev>
In-Reply-To: <254797@nixpkgs.nixlore.dev>
References: <254797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254797#pullrequestreview-1714466346
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package builds and launches.
It outputs `update-electron-app config looks good; aborting updates since app is in development mode`, but I don't know whether the app being in "development mode" is a problem for other functionality (disabling the auto-updater is good).
