From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python3.pkgs.pipInstallHook: don't warn on script installation
Date: Fri, 20 Nov 2020 20:00:55 +0000
Message-ID: <104411.r535738614@nixpkgs.nixlore.dev>
In-Reply-To: <104411@nixpkgs.nixlore.dev>
References: <104411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104411#pullrequestreview-535738614
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Maybe we should just put it on `PATH`, also considering tests. I don't know what the best solution is, but indeed we should get rid of this warning.

Reviewed-by: FRidh <FRidh@users.noreply.github.com>
