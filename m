From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 207 -> 209
Date: Mon, 28 Mar 2022 20:44:09 +0000
Message-ID: <166140.c1081123135@nixpkgs.nixlore.dev>
In-Reply-To: <166140@nixpkgs.nixlore.dev>
References: <166140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166140#issuecomment-1081123135
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:

- https://diffoscope.org/news/diffoscope-208-released/
- https://diffoscope.org/news/diffoscope-209-released/

Changes seem very minimal and I don't expect any regressions from them.

Result of `nixpkgs-review pr 166140` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- diffoscope
- diffoscopeMinimal

Seems to run fine and gives a diff when invoked on 2 different text files.
