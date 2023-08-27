From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Sun, 27 Aug 2023 20:51:28 +0000
Message-ID: <251465.r1597187917@nixpkgs.nixlore.dev>
In-Reply-To: <251465@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#pullrequestreview-1597187917
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remember to
- Create a commit for each new maintainer inserted in maintainers file;
- Create a commit for each package added
  - The commits should be topologically sorted (if X depends of Y, then X should be added after Y).
