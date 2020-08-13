From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPlatform.buildRustPackage: Allow fetching `Cargo.lock` from a different URL
Date: Thu, 13 Aug 2020 12:13:37 +0000
Message-ID: <95331.c673441418@nixpkgs.nixlore.dev>
In-Reply-To: <95331@nixpkgs.nixlore.dev>
References: <95331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95331#issuecomment-673441418
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you somehow use `cargoPatches` for instance?
