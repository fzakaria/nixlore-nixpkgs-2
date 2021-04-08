From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: add updateScript and update versions
Date: Thu, 08 Apr 2021 17:55:06 +0000
Message-ID: <118831.c816022459@nixpkgs.nixlore.dev>
In-Reply-To: <118831@nixpkgs.nixlore.dev>
References: <118831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118831#issuecomment-816022459
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118831` at d5ca42d6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- couchdb
- couchdb2
- cuter
- erlangR18
- erlangR19
- lfe_1_2
- wings
- yaws

  1 package failed to build:

- couchdb3 <https://gist.github.com/749fb692f152d3e5e4e54ed3f07244ea>

  1 package skipped due to time constraints:

- erlangR20

  4 packages built successfully:

- asls
- erlangR21
- erlangR22
- lfe (lfe_1_3)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118831` at cbf73f08 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- couchdb
- cuter
- erlangR18
- erlangR19
- lfe_1_2
- yaws

  1 package skipped due to time constraints:

- erlangR20

  7 packages built successfully:

- asls
- couchdb2
- couchdb3
- erlangR21
- erlangR22
- lfe (lfe_1_3)
- wings
