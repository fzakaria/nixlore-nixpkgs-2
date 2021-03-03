From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclib: 20210223 -> 20210226
Date: Wed, 03 Mar 2021 15:30:41 +0000
Message-ID: <114960.c789799858@nixpkgs.nixlore.dev>
In-Reply-To: <114960@nixpkgs.nixlore.dev>
References: <114960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114960#issuecomment-789799858
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm I just got word from the maintainer (https://github.com/JohnCremona/eclib/issues/64#issuecomment-789793808) that version bumps in `eclib` do not necessarily mean new releases (the project exclusively uses GitHub releases for that, tags and version bumps are to be ignored). If it's super simple to make `nixpkgs-update` use GH releases for deciding when to update this package, I'd appreciate the change. Don't worry about it if it takes more than 30 seconds :)
