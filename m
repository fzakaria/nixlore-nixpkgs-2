From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: actually use installPath
Date: Wed, 10 Jan 2024 07:10:25 +0000
Message-ID: <251267.r1812542740@nixpkgs.nixlore.dev>
In-Reply-To: <251267@nixpkgs.nixlore.dev>
References: <251267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251267#pullrequestreview-1812542740
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. If I understand that correctly, `installPath` is expected to be used with `placeholder "out"`? Perhaps an example in the docs would help.

Reviewed-by: tie <tie@users.noreply.github.com>
