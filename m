From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey: drop from all-packages, add to aliases
Date: Fri, 09 Oct 2020 17:36:51 +0000
Message-ID: <100089.c706313146@nixpkgs.nixlore.dev>
In-Reply-To: <100089@nixpkgs.nixlore.dev>
References: <100089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100089#issuecomment-706313146
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, ofborg has been... Anyways, we can fix it by just replacing uses of `spidermonkey` in nixpkgs with the versioned attribute.
