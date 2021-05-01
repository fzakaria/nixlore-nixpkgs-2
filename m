From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Sat, 01 May 2021 14:53:36 +0000
Message-ID: <121391.c830644871@nixpkgs.nixlore.dev>
In-Reply-To: <121391@nixpkgs.nixlore.dev>
References: <121391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121391#issuecomment-830644871
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly there might be a trade-off. Unpacking with nix once is probably slow on the first run, but maybe it‘ll be faster when rerunning?
