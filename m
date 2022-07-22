From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prettier-plugin-astro: init at 0.1.1
Date: Fri, 22 Jul 2022 07:50:03 +0000
Message-ID: <180181.c1192287934@nixpkgs.nixlore.dev>
In-Reply-To: <180181@nixpkgs.nixlore.dev>
References: <180181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180181#issuecomment-1192287934
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had to manually revert an automatic update for an unrelated broken package uploaded Saturday: https://github.com/xtuc/webassemblyjs/issues/1132. I assume that will be fixed before we have to rebuild node-packages again.

Just tried to add one new packages and run into the same issue. Seems it has not been fixed over there: https://github.com/xtuc/webassemblyjs/issues/1132.

seems rebuilding-nodePackages is blocked for now. @andersk could you explain what you did to add your new dependency anyways?
