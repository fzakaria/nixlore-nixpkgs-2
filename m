From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [staging-next] Python fixes
Date: Mon, 01 Mar 2021 15:11:52 +0000
Message-ID: <114639.c788023425@nixpkgs.nixlore.dev>
In-Reply-To: <114639@nixpkgs.nixlore.dev>
References: <114639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114639#issuecomment-788023425
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > EDIT: however, it looks like you removed `docopt` which is still useful. Sorry for causing you the need to rebase
> 
> Ptpython doesn't use docopt (anymore): https://github.com/prompt-toolkit/ptpython/search?q=docopt

I meant, removing the unneeded dependencies is still a positive change to nixpkgs, and we should probably include your change it. Re-reading what I said, it is very ambiguous if I was talking about your change or upstream's change.

EDIT: wording.. again :)
