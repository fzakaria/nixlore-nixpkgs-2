From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.attrsets: Add genAttrs'
Date: Fri, 06 Jan 2023 23:33:57 +0000
Message-ID: <209376.c1374255979@nixpkgs.nixlore.dev>
In-Reply-To: <209376@nixpkgs.nixlore.dev>
References: <209376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209376#issuecomment-1374255979
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renamed to `mapListToAttrs` and `mapListToAttrs'` while providing deprecation warning for `genAttrs` in 16cda89.
