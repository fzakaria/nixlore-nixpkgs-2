From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] several typos
Date: Tue, 09 May 2023 11:54:37 +0000
Message-ID: <230753.c1540013296@nixpkgs.nixlore.dev>
In-Reply-To: <230753@nixpkgs.nixlore.dev>
References: <230753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230753#issuecomment-1540013296
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wegank Should I remove changes that trigger rebuilds and leave those typos unfixed?

You can put the commits that trigger rebuilds in a separate PR targeting the staging branch.

> Or should I create separate PRs for each of them?

Probably not.

> If so, may I force push here?

Definitely. Redundant commits should always be squashed.
