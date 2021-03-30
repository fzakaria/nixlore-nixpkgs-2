From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildCrystalPackage doesn't handle transitive dependencies
Date: Tue, 30 Mar 2021 08:28:56 +0000
Message-ID: <118017.c810026199@nixpkgs.nixlore.dev>
In-Reply-To: <118017@nixpkgs.nixlore.dev>
References: <118017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118017#issuecomment-810026199
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this was a red herring due to https://github.com/crystal-lang-tools/scry/pull/183
