From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsa-udev-rules: fix compatibility with new Oryx
Date: Mon, 03 Oct 2022 15:11:31 +0000
Message-ID: <193912.c1265615780@nixpkgs.nixlore.dev>
In-Reply-To: <193912@nixpkgs.nixlore.dev>
References: <193912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193912#issuecomment-1265615780
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution with the plugdev group would be great. Thanks for checking it.

If that works, we can just wait for the update if the wally repository.

And I'm not very familiar with nix, would you mind adding a PR that adds the user to the plugdev group when this option is enabled?
