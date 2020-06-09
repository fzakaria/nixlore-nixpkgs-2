From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra-unstable-2020-04-16 is broken on 20.03
Date: Tue, 09 Jun 2020 11:44:29 +0000
Message-ID: <89305.c641236834@nixpkgs.nixlore.dev>
In-Reply-To: <89305@nixpkgs.nixlore.dev>
References: <89305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89305#issuecomment-641236834
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by the backport of #89297 in 92d5b1b55f68971ac3c6a13af308af3a0d39e30c.
