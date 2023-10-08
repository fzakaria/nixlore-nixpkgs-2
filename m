From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] kubo: use buildGo120Module due to breakage after default go version bump
Date: Sun, 08 Oct 2023 10:46:12 +0000
Message-ID: <257901.c1751995132@nixpkgs.nixlore.dev>
In-Reply-To: <257901@nixpkgs.nixlore.dev>
References: <257901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257901#issuecomment-1751995132
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kubo v0.23.0 is compatible with Go 1.21. Should we revert this after #259745 is merged and staging-next is merged into master or what is the best way to handle this?
