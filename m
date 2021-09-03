From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: init at 2.30.0
Date: Fri, 03 Sep 2021 18:27:30 +0000
Message-ID: <135934.c912728984@nixpkgs.nixlore.dev>
In-Reply-To: <135934@nixpkgs.nixlore.dev>
References: <135934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135934#issuecomment-912728984
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Thanks @pimeys for the feedback, your insight is very helpful.~~

~~> So, I think we need another npm package packaged to nix:
npmjs.com/package/@prisma/client~~

~~Actually, this is the one I need... Did not realise it was not bundled in `prisma` :facepalm:~~

Counter-:facepalm:: I need the CLI (which is `prisma`), but not the client.
