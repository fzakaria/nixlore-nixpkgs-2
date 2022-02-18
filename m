From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Fri, 18 Feb 2022 20:38:46 +0000
Message-ID: <118661.c1045150092@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-1045150092
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like something regressed? This issue was referenced 10 times within the last 7 hours. And most of them look like false positives. I noticed this via https://github.com/NixOS/nixpkgs/commit/71ecd7e1688f67a1970e8ee9fded31c2ece429d2 which was a normal merge (no rebasing or squashing) via the GH web UI.
