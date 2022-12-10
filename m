From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle_4, gradle_5: remove
Date: Sat, 10 Dec 2022 12:18:04 +0000
Message-ID: <205388.r1212562726@nixpkgs.nixlore.dev>
In-Reply-To: <205388@nixpkgs.nixlore.dev>
References: <205388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205388#pullrequestreview-1212562726
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@tjni Good idea. #205169 skips Gradle 5 (last release 2019-11-01) which is super old as well, and Gradle 6, which is not the most recent version. That's better than just going from 4 to 5. So I'd say, let us wait for that PR, then update this one.
