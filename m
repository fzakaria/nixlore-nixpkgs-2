From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.25.0 -> 1.26.0
Date: Thu, 28 Jan 2021 08:58:30 +0000
Message-ID: <110949.c768903558@nixpkgs.nixlore.dev>
In-Reply-To: <110949@nixpkgs.nixlore.dev>
References: <110949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110949#issuecomment-768903558
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git cherry-pick -x <rev>`, rebuild/test, `git push upstream/release-YY.MM` is for most leaf-packages sufficient.
