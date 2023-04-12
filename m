From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: 2022-12 -> 2023-03
Date: Wed, 12 Apr 2023 17:23:44 +0000
Message-ID: <224928.c1505651132@nixpkgs.nixlore.dev>
In-Reply-To: <224928@nixpkgs.nixlore.dev>
References: <224928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224928#issuecomment-1505651132
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking ready for review; this has been working fine for me at work this week.

On the subject of `aarch64`, I know the hashes are correct, but I'm unable to build the packages because various upstream dependencies don't cross-compile cleanly.  I'll leave it to others to decide on the importance of testing on that platform before merging this.
