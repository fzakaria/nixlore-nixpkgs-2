From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] bepasty: 0.5.0 -> 1.0.0
Date: Mon, 15 Mar 2021 20:53:27 +0000
Message-ID: <116429.r612634141@nixpkgs.nixlore.dev>
In-Reply-To: <116429@nixpkgs.nixlore.dev>
References: <116429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116429#pullrequestreview-612634141
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
  ERROR: Could not find a version that satisfies the requirement XStatic-asciinema-player (from bepasty)
  ERROR: No matching distribution found for XStatic-asciinema-player
```
That library is not in Nixpkgs yet, so you need to add it.
