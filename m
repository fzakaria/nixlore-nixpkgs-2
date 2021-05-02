From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-podcast: init at 3.0.0
Date: Sun, 02 May 2021 12:23:47 +0000
Message-ID: <121392.r649910893@nixpkgs.nixlore.dev>
In-Reply-To: <121392@nixpkgs.nixlore.dev>
References: <121392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121392#pullrequestreview-649910893
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks pretty good already. Can you fix up two more things?

The maintainer-list change should be its own commit, since it relates to another file in the repository. And the tests change can be squashed into the package commit itself.
