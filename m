From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sqlalchemy: 1.3.23 -> 1.4.13
Date: Sat, 08 May 2021 18:29:48 +0000
Message-ID: <121854.r655012869@nixpkgs.nixlore.dev>
In-Reply-To: <121854@nixpkgs.nixlore.dev>
References: <121854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121854#pullrequestreview-655012869
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

actually, read the deprecations: https://docs.sqlalchemy.org/en/14/changelog/changelog_14.html#change-1.4.0b1

I would rather not have to deal with the potential of mass breakages. Please wait til the 14th (staging will no longer see changes in the release) to merge.
