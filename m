From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] added gazou package
Date: Fri, 18 Aug 2023 23:20:37 +0000
Message-ID: <250029.r1585305893@nixpkgs.nixlore.dev>
In-Reply-To: <250029@nixpkgs.nixlore.dev>
References: <250029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250029#pullrequestreview-1585305893
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There are many issues with this which I have told to the author over discord. Some of these issues include:
- You haven't added yourself to the maintainers list file (should be separate commit before other one)
- Commit is named wrong
- Included a license and readme in the folder, which I believe is not normally done
- Didn't add package to all-packages.nix
- Package is in an bad location, as it is not a development tool.
