From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element: 1.7.28 -> 1.7.29 (backport to 20.09)
Date: Tue, 25 May 2021 14:06:28 +0000
Message-ID: <124327.c847900375@nixpkgs.nixlore.dev>
In-Reply-To: <124327@nixpkgs.nixlore.dev>
References: <124327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124327#issuecomment-847900375
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, derp. You forgot to cherry-pick with `-x` as noted in https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#backporting-changes.
