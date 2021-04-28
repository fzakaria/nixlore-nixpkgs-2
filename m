From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: editorconfig enforcement for PR is counterproductive
Date: Wed, 28 Apr 2021 14:09:16 +0000
Message-ID: <121027.c828486809@nixpkgs.nixlore.dev>
In-Reply-To: <121027@nixpkgs.nixlore.dev>
References: <121027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121027#issuecomment-828486809
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes?

We expect people to format commit messages a certain way, we expect ofborg to pass eval, we (usually) expect builds to pass.

Why is not introducing whitespace, trailing newlines and tabs such an inconvenience?

With the action it is at least consistent, we have rules and they are followed. 

Without the action it's a free for all, sporadically enforced by reviewers and contributors.

Is that a better experience for contributors, having some people asking for fixes and others ignoring it?
