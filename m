From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bazel_6: init with a WIP implem
Date: Mon, 05 Sep 2022 07:15:35 +0000
Message-ID: <186106.c1236623208@nixpkgs.nixlore.dev>
In-Reply-To: <186106@nixpkgs.nixlore.dev>
References: <186106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186106#issuecomment-1236623208
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a transient network failure to me. Let's wait next eval ?

Le 5 septembre 2022 01:30:02 GMT+02:00, Uri Baghin ***@***.***> a écrit :
>Darwin built on hydra, so the failure was an ofborg specific issue: https://hydra.nixos.org/eval/1779113?filter=bazel_6&compare=1779052&full=#tabs-aborted
>
>However linux seems to have failed, though I don't understand the failure. Is it because of sandboxing?
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/186106#issuecomment-1236435917
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
