From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatall: init at 1.54.83
Date: Tue, 07 Nov 2023 16:09:02 +0000
Message-ID: <254797.r1718109799@nixpkgs.nixlore.dev>
In-Reply-To: <254797@nixpkgs.nixlore.dev>
References: <254797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254797#pullrequestreview-1718109799
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and launches successfully on x86_64-linux (when cherry-picked onto current master).

I'm surprised the "Help" menu is empty though. Is that expected for this program?

New output is `Electron's autoUpdater does not support the 'linux' platform`, which is good (for now).

Reviewed-by: FliegendeWurst <FliegendeWurst@users.noreply.github.com>
