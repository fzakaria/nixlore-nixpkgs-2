From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: fix getting a location if the computer has no wifi
Date: Sat, 22 May 2021 11:20:41 +0000
Message-ID: <123593.c846393799@nixpkgs.nixlore.dev>
In-Reply-To: <123593@nixpkgs.nixlore.dev>
References: <123593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123593#issuecomment-846393799
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `services.geoclue2.enableWifi = false` does not fix the issue for me.
