From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser crashes on unstable
Date: Fri, 09 Apr 2021 06:11:07 +0000
Message-ID: <118784.c816436118@nixpkgs.nixlore.dev>
In-Reply-To: <118784@nixpkgs.nixlore.dev>
References: <118784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118784#issuecomment-816436118
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I had to guess, @dotlambda is running a system built from a git checkout, so the version is something like `VERSION="21.05.git.3d1a771"` which doesn't trigger the crash.
