From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsStatic.cachix` fails to build
Date: Fri, 26 Jan 2024 11:42:24 +0000
Message-ID: <188401.c1911941774@nixpkgs.nixlore.dev>
In-Reply-To: <188401@nixpkgs.nixlore.dev>
References: <188401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188401#issuecomment-1911941774
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might this patch help? I've had no success testing it for other reasons, but considering the error message above, it might be the only blocker this time.
- https://github.com/hercules-ci/hercules-ci-agent/pull/448
