From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.mpack: 1.0.9 -> 1.0.10
Date: Tue, 03 Oct 2023 15:50:29 +0000
Message-ID: <245644.c1745256554@nixpkgs.nixlore.dev>
In-Reply-To: <245644@nixpkgs.nixlore.dev>
References: <245644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245644#issuecomment-1745256554
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto, I can't reproduce the failure with newer Clang. This means I can't rely on no failure after the bump occurring as a signal for whether or not this works. I don't expect any problems but I try to be diligent in testing.
