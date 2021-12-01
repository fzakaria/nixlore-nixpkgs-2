From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init python/pass2csv: init at 0.3.2
Date: Wed, 01 Dec 2021 16:49:06 +0000
Message-ID: <148102.c983830303@nixpkgs.nixlore.dev>
In-Reply-To: <148102@nixpkgs.nixlore.dev>
References: <148102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148102#issuecomment-983830303
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Before adding a post patch phase I would rather just add a patch file. But as this is not needed as we have a working commit.

That's also an option, but in such case we should set `version = "unstable-2021-11-30";` instead of `version = "0.3.1";`.
