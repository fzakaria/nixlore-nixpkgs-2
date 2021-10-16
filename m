From: "averms" <averms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luarocks: 3.2.1 -> 3.7.0
Date: Sat, 16 Oct 2021 05:39:38 +0000
Message-ID: <141718.c944861224@nixpkgs.nixlore.dev>
In-Reply-To: <141718@nixpkgs.nixlore.dev>
References: <141718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141718#issuecomment-944861224
X-GitHub-Login: averms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that is a problem. It seems the shared object for libluv is not even being built.
