From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: init at 0.4.4
Date: Wed, 06 Sep 2023 15:12:13 +0000
Message-ID: <253578.c1708572808@nixpkgs.nixlore.dev>
In-Reply-To: <253578@nixpkgs.nixlore.dev>
References: <253578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253578#issuecomment-1708572808
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also why is this a draft ? Does the package fail to build ?

It seems to build on ofborg, but I couldn't test locally because cache.nixos.org doesn't seem to have a dependency I needed and building it took an unreasonable amount of time, so I was waiting for it to be cached.

If anyone else can test this locally and report back if it's working I'd mark it ready for review.
