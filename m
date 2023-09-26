From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fdk-aac: fix the license
Date: Tue, 26 Sep 2023 08:04:55 +0000
Message-ID: <257338.c1735034302@nixpkgs.nixlore.dev>
In-Reply-To: <257338@nixpkgs.nixlore.dev>
References: <257338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257338#issuecomment-1735034302
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a viable domain link for this?

What about https://sourceforge.net/p/opencore-amr/fdk-aac/ci/master/tree/NOTICE?

> Does this license count as "free"?

Looks like it, see e.g. https://www.gnu.org/licenses/license-list.en.html#fdk

Fedora seems to be changing their mind about it due to the lack of patent license, but that would also apply to e.g. CC0, which we consider to be free.

---

Please make sure your commit messages are formatted according to CONTRIBUTING.md.
