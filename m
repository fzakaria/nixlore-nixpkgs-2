From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixopsUnstable` does not build on `x86_64-darwin` because of `zfs-user-2.1.5`
Date: Wed, 06 Mar 2024 23:52:00 +0000
Message-ID: <194333.c1982062049@nixpkgs.nixlore.dev>
In-Reply-To: <194333@nixpkgs.nixlore.dev>
References: <194333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194333#issuecomment-1982062049
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 has repackaged it without poetry2nix, and after #292099 it builds on x86_64-darwin.
