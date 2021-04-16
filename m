From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptography: Update Cargo hash
Date: Fri, 16 Apr 2021 17:33:13 +0000
Message-ID: <119640.r637944973@nixpkgs.nixlore.dev>
In-Reply-To: <119640@nixpkgs.nixlore.dev>
References: <119640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119640#pullrequestreview-637944973
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the hash change but I also don't know why. Two suggestions:
1) The commit message should use the attribute name (e.g. `python3Packages.cryptography` instead of `python-cryptography` - see previous history)
2) Optional: Would it be possible to add that email address to your GitHub account (not required but would be useful in general - then GH can link commits to you)
