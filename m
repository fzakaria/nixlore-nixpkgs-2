From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pycaption: 2.1.0 -> 2.1.1
Date: Sat, 21 Jan 2023 18:25:06 +0000
Message-ID: <211876.r1264650505@nixpkgs.nixlore.dev>
In-Reply-To: <211876@nixpkgs.nixlore.dev>
References: <211876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211876#pullrequestreview-1264650505
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
passthru.optional-dependencies = {
  transcript = [ nltk ];
};
```
