From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken iagno package
Date: Tue, 29 Dec 2020 13:02:27 +0000
Message-ID: <105028.c752067345@nixpkgs.nixlore.dev>
In-Reply-To: <105028@nixpkgs.nixlore.dev>
References: <105028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105028#issuecomment-752067345
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That actually fixed a different issue on master, we still need to backport https://github.com/NixOS/nixpkgs/commit/291bb3c859332fd2b3b41715c33c5b0b87891dc6 to 20.09.
