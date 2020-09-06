From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utils.bash: revert #93560 for darwin, unblocks channels
Date: Sun, 06 Sep 2020 16:17:50 +0000
Message-ID: <97296.c687831746@nixpkgs.nixlore.dev>
In-Reply-To: <97296@nixpkgs.nixlore.dev>
References: <97296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97296#issuecomment-687831746
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revert of this along with the faulty commit is in staging as e560459c5b06ce1351ae5eb8988f8ce87602058a. We should not forget to backport that to 20.09.
