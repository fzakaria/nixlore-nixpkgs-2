From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: add rebase-staging.yml
Date: Fri, 25 Dec 2020 21:17:01 +0000
Message-ID: <107520.c751291591@nixpkgs.nixlore.dev>
In-Reply-To: <107520@nixpkgs.nixlore.dev>
References: <107520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107520#issuecomment-751291591
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we had something in the nixpkgs manual for rebasing.

Nothing that covers changing base branches. Also I don't think the nixpkgs manual would be good place for this, maybe a separate doc that can be linked from the README and/or `.github/CONTRIBUTING.md` that can consolidates the existing CI/staging mentions we have there and can also cover github specific stuff like actions?
