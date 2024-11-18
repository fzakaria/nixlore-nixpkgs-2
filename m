From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Mon, 18 Nov 2024 19:32:18 +0000
Message-ID: <205690.c2483931102@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-2483931102
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> *I can't edit the issue's description, if somebody could add the mentioned issues / PRs, that would be great.*

Yes and [yes](https://github.com/NixOS/nixpkgs-committers/issues/50#issuecomment-2483923688) :)

By the way, I think that we can’t just replace all use of `substituteAll` with `replaceVars`, but I’m forgetting why. Something about `placeholder`?
