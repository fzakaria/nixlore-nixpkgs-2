From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook fails badly with stdenvNoCC
Date: Fri, 17 Sep 2021 20:45:39 +0000
Message-ID: <137982.c922071378@nixpkgs.nixlore.dev>
In-Reply-To: <137982@nixpkgs.nixlore.dev>
References: <137982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137982#issuecomment-922071378
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added another small commit (https://github.com/NixOS/nixpkgs/pull/137886/commits/3729409bae00f62c18f1d42e1e9d8ae002444221) to #137886 that I believe should fix this. @DavHau @nomeata feel free to give it a try and see if it works for you.
