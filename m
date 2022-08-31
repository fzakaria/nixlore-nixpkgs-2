From: "macalinao" <macalinao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] move-cli: init at unstable-2022-08-28
Date: Wed, 31 Aug 2022 22:39:28 +0000
Message-ID: <188655.c1233496450@nixpkgs.nixlore.dev>
In-Reply-To: <188655@nixpkgs.nixlore.dev>
References: <188655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188655#issuecomment-1233496450
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > also waiting on merge of #188987 for solc tests
> 
> Hi I got here from #188987 . I wonder why move needs older version of solc, is it because the tests are broken with newer solc or is there other reasons? I can't find this mentioned anywhere in https://github.com/move-language/move

Yes the tests are broken with newer solc
