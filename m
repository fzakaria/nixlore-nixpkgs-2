From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request for texlive package: expl3
Date: Wed, 25 Jan 2023 11:17:40 +0000
Message-ID: <211145.c1403454292@nixpkgs.nixlore.dev>
In-Reply-To: <211145@nixpkgs.nixlore.dev>
References: <211145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211145#issuecomment-1403454292
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it was. It was missing when I tried compiling my LaTeX doc. 
I already solved the issue for me by manually upgrading the mirror on my fork. I've noticed that nixpkgs uses a mirror at the end of every year to pull texlive packages. So my request would be to update the mirror being used since 2022 has ended. If it hasn't been done already while I wasn't looking ofc.

​

On Jan 16, 2023, 21:55, at 21:55, Dmitry Kalinkin ***@***.***> wrote:
>Is this just `texlive.l3kernel`?
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/211145#issuecomment-1384540519
>You are receiving this because you authored the thread.
>
>Message ID: ***@***.***>
