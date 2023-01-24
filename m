From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n98-magerun: init at 2.3.0, n98-magerun2: init at 6.1.1
Date: Tue, 24 Jan 2023 13:16:34 +0000
Message-ID: <212296.c1401934356@nixpkgs.nixlore.dev>
In-Reply-To: <212296@nixpkgs.nixlore.dev>
References: <212296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212296#issuecomment-1401934356
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @fballiano,

I don't think making a fork is a good solution.

I think that the best temporary solution is to use https://github.com/netz98/n98-magerun1-dist until things are sorted out.
By using this repo, you get the benefit of having `magerun` always up to date in Nix/NixOS without worrying about doing it yourself.
