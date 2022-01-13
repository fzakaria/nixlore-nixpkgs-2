From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.catalogue: disable failing test
Date: Thu, 13 Jan 2022 19:56:38 +0000
Message-ID: <154925.c1012460587@nixpkgs.nixlore.dev>
In-Reply-To: <154925@nixpkgs.nixlore.dev>
References: <154925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154925#issuecomment-1012460587
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 154925` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python310Packages.spacy
- python310Packages.spacy-transformers
- python310Packages.textacy
- python310Packages.thinc
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy
- python39Packages.thinc

  6 packages built:

- python310Packages.catalogue
- python310Packages.spacy-pkuseg
- python310Packages.srsly
- python39Packages.catalogue
- python39Packages.spacy-pkuseg
- python39Packages.srsly
