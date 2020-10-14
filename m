From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php: PEAR.php cannot be found
Date: Wed, 14 Oct 2020 05:49:12 +0000
Message-ID: <100440.c708172474@nixpkgs.nixlore.dev>
In-Reply-To: <100440@nixpkgs.nixlore.dev>
References: <100440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100440#issuecomment-708172474
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@buckley310 Thanks for reporting this issue! Your guess was right on spot and it was a really simple fix it seems :slightly_smiling_face: 

As you may have seen: Right after 20.03 branched off we started a big refactoring of the PHP ecosystem. So bugs and issues was to be expected :slightly_smiling_face:
