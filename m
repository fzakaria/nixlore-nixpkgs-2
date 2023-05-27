From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeTextFile: set meta.mainProgram based on destination
Date: Sat, 27 May 2023 16:38:07 +0000
Message-ID: <234454.c1565586723@nixpkgs.nixlore.dev>
In-Reply-To: <234454@nixpkgs.nixlore.dev>
References: <234454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234454#issuecomment-1565586723
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`writeShellApplication` contains similar statement, which can also be removed along with this change.
