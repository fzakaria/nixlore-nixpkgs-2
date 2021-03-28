From: "cstich" <cstich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Sun, 28 Mar 2021 15:12:48 +0000
Message-ID: <117881.c808910158@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-808910158
X-GitHub-Login: cstich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally speaking I am also in favor of making the naming convention of "lts/stable" the new default. Not sure how much need there is to keep numbered versions (internally). Even if we don't keep numbered versions around it should be relatively straightforward for a user to use the stable version from a previous NixOS release, no?
