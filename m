From: "Zaedus" <Zaedus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] citra: nightly 1765 -> 1873, canary 2146 -> 2440
Date: Sun, 02 Apr 2023 17:14:26 +0000
Message-ID: <224337.c1493394553@nixpkgs.nixlore.dev>
In-Reply-To: <224337@nixpkgs.nixlore.dev>
References: <224337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224337#issuecomment-1493394553
X-GitHub-Login: Zaedus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Before you merge!** Please know that my fix to a problem I don't understand does not feel like the correct solution. At the moment I symlink one directory to another to allow a file to be found by cmake. All the information I know about this error is present [here](https://discourse.nixos.org/t/bumping-citra-to-latest-version-running-into-unexplained-behavior/26912). Please let me know if this is an acceptable solution and what I might do to properly fix this problem.
