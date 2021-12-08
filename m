From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage cannot cross-compile anymore
Date: Wed, 08 Dec 2021 13:07:24 +0000
Message-ID: <149593.c988799600@nixpkgs.nixlore.dev>
In-Reply-To: <149593@nixpkgs.nixlore.dev>
References: <149593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149593#issuecomment-988799600
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails during the check phase and it seems 85c63a515d21c8fa27a561a9b8a1db5b18118e39 is what broke it. @risicle
