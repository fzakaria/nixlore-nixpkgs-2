From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sun, 03 Oct 2021 19:49:09 +0000
Message-ID: <121583.c933014354@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-933014354
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you remember my comment on breaking this PR into phases?
I would have preferred to propose PRs in an incremental manner, to not scare reviewers.
It's usually merged faster that way.
Also commits need to be broken down, as in, commits should reflect the phases.
For example. The list of extensions of each registry should be a commit in itself.

Btw, I consider this PR relevant and agree this should happen.
