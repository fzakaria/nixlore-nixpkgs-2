From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.unite-shell: rename to gnomeExtensions.unite
Date: Sun, 24 Jan 2021 23:05:00 +0000
Message-ID: <109880.c766455761@nixpkgs.nixlore.dev>
In-Reply-To: <109880@nixpkgs.nixlore.dev>
References: <109880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109880#issuecomment-766455761
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kind of surprised ofborg didn't fail, as it should have tried to do query rebuilds... unless that's done with `allowAliases = false;`
