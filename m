From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos installer tests fail
Date: Wed, 26 Aug 2020 15:46:33 +0000
Message-ID: <96361.c680962752@nixpkgs.nixlore.dev>
In-Reply-To: <96361@nixpkgs.nixlore.dev>
References: <96361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96361#issuecomment-680962752
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, looking at the discussion in https://github.com/NixOS/nixpkgs/commit/43e30b1eadac5f86fe6f91b13ebcace88bf8a597, we'll need to find the necessary `extraDepenencies` for the installer VM.
