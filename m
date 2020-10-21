From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: 3.7.2 -> 3.7.3
Date: Wed, 21 Oct 2020 21:42:56 +0000
Message-ID: <101267.r514208294@nixpkgs.nixlore.dev>
In-Reply-To: <101267@nixpkgs.nixlore.dev>
References: <101267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101267#pullrequestreview-514208294
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look okay:

> * Noteworthy changes in release 3.7.3 (2020-10-13) [stable]
> 
> ** Bug fixes
> 
>   Fix concurrent build issues.
> 
>   The bison executable is no longer linked uselessly against libreadline.
> 
>   Fix incorrect use of yytname in glr.cc.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
