From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cling: update to 0.9
Date: Mon, 21 Nov 2022 23:24:43 +0000
Message-ID: <202114.c1322790653@nixpkgs.nixlore.dev>
In-Reply-To: <202114@nixpkgs.nixlore.dev>
References: <202114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202114#issuecomment-1322790653
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you do the same?

I can try! The PR you sent scares me a little because it looks like ROOT has its own copy of Cling checked in, and these fixes are being made directly against that. Would it make sense to being such fixes over to Cling's repo at https://github.com/root-project/cling ?

EDIT: after some more investigation it seems ROOT's version of Cling is almost the same as the master branch of the Cling repo.
