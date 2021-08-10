From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: add extension parameter
Date: Tue, 10 Aug 2021 17:01:44 +0000
Message-ID: <133350.c896154572@nixpkgs.nixlore.dev>
In-Reply-To: <133350@nixpkgs.nixlore.dev>
References: <133350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133350#issuecomment-896154572
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I’ve applied the suggested changes with a change of adding a dot between “download” and extension. This way, the extension can be specified as either `.zip` or `zip`. (I hope this improves DX.)
