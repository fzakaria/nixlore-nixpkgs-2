From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixVersions.nix_2_13: init at 2.13.1
Date: Sun, 22 Jan 2023 09:43:23 +0000
Message-ID: <211290.c1399441304@nixpkgs.nixlore.dev>
In-Reply-To: <211290@nixpkgs.nixlore.dev>
References: <211290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211290#issuecomment-1399441304
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix 2.13.1 is in master, we just reverted making it the default.

nix-eval-jobs is still pinned to 2.12, didn't revert as I wasn't sure if it or nix would get fixed first.
