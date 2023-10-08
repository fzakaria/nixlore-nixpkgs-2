From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] kubo: use buildGo120Module due to breakage after default go version bump
Date: Sun, 08 Oct 2023 11:11:17 +0000
Message-ID: <257901.c1752000355@nixpkgs.nixlore.dev>
In-Reply-To: <257901@nixpkgs.nixlore.dev>
References: <257901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257901#issuecomment-1752000355
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could open that PR against `staging-next` branch and include the revert.
(and if `staging-next` gets merged sooner than that PR, simply retarget it to master)
