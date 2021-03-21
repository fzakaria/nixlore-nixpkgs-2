From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: don't rely on patch timestamps in build
Date: Sun, 21 Mar 2021 18:02:01 +0000
Message-ID: <117127.c803632979@nixpkgs.nixlore.dev>
In-Reply-To: <117127@nixpkgs.nixlore.dev>
References: <117127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117127#issuecomment-803632979
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea. I can split it up tomorrow, if you want it sooner feel free to open a separate PR

On 21 March 2021 17:33:10 CET, Anders Kaseorg ***@***.***> wrote:
>I assume that the `bash` change needs to go through `staging`. Perhaps it can be split from the `bash_5` change, which is the only one causing a real problem right now and can go through `master`.
>
>-- 
>You are receiving this because you authored the thread.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/117127#issuecomment-803617069
