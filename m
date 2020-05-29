From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniguruma: switch to autotools
Date: Fri, 29 May 2020 05:55:52 +0000
Message-ID: <89141.c635775769@nixpkgs.nixlore.dev>
In-Reply-To: <89141@nixpkgs.nixlore.dev>
References: <89141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89141#issuecomment-635775769
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea why this change fixes the `pkgsi686Linux.jq` tests?

No. I was looking to see if anyone else had encountered this and noticed that no one else seems to be using a cmake build and upstream doesn't really mention it.
