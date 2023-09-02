From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.castor: init at 0.8.0
Date: Sat, 02 Sep 2023 10:09:42 +0000
Message-ID: <252778.c1703788521@nixpkgs.nixlore.dev>
In-Reply-To: <252778@nixpkgs.nixlore.dev>
References: <252778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252778#issuecomment-1703788521
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because this is how it's mostly done everywhere in `nixpkgs`.

I would rather ask: "what is the practical reason to nest every single software depending on `php` under `php.packages` ?"
