From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curv: init at 0.5
Date: Wed, 15 Mar 2023 15:59:52 +0000
Message-ID: <215119.c1470307319@nixpkgs.nixlore.dev>
In-Reply-To: <215119@nixpkgs.nixlore.dev>
References: <215119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215119#issuecomment-1470307319
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force-pushed a fix with reordered attrs and added the upstream-documented darwin deps, but the build still seems to fail. Without a  mac to test with i'll mark it as broken on darwin.


@ofborg build curv
