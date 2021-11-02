From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citra: 2020-12-07 -> 2021-11-01 & fix qt interface
Date: Tue, 02 Nov 2021 15:16:17 +0000
Message-ID: <144191.c957798074@nixpkgs.nixlore.dev>
In-Reply-To: <144191@nixpkgs.nixlore.dev>
References: <144191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144191#issuecomment-957798074
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I am not a maintainer)
You missed #142700 (by me) and #128541.
Since your version is newer you could incorporate the extra changes I made in the former.
The maintainers probably won't merge this in this state, since the package has too much vendoring (which is what they said in both PRs).
Don't ask me how to devendor though, I don't know,
