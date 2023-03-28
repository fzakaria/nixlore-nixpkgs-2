From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discordo: init at unstable-2023-04-07
Date: Tue, 28 Mar 2023 13:07:34 +0000
Message-ID: <210667.c1486856001@nixpkgs.nixlore.dev>
In-Reply-To: <210667@nixpkgs.nixlore.dev>
References: <210667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210667#issuecomment-1486856001
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll want to update the title of the PR to match the new commit description.

This also builds and runs successfully as a static binary, so I'd suggest adding `CGO_ENABLED = 0;`
