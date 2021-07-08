From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages: allow hnix-store-{core,remote} 0.5
Date: Thu, 08 Jul 2021 14:44:11 +0000
Message-ID: <129634.c876499996@nixpkgs.nixlore.dev>
In-Reply-To: <129634@nixpkgs.nixlore.dev>
References: <129634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129634#issuecomment-876499996
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an idea: if to produce a lot of files (maybe a file per project/package) - there probably would be drastically fewer regeneration diff conflicts (I think).
