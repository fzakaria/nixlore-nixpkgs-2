From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.attrsets: Add genAttrs'
Date: Fri, 06 Jan 2023 20:57:30 +0000
Message-ID: <209376.r1239398701@nixpkgs.nixlore.dev>
In-Reply-To: <209376@nixpkgs.nixlore.dev>
References: <209376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209376#pullrequestreview-1239398701
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do think this is functionality that would be helpful, but I think it would be better called `mapListToAttrs` for consistency with `listToAttrs`, `mapAttrsToList`, etc.
