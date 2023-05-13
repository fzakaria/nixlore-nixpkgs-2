From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Sat, 13 May 2023 11:02:36 +0000
Message-ID: <210685.c1546622661@nixpkgs.nixlore.dev>
In-Reply-To: <210685@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#issuecomment-1546622661
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am travelling right now so i can not check in detail, but it might be that there is no graphical environment available in the ofborg script making plots fail.

On 13 May 2023 12:33:49 CEST, fedeinthemix ***@***.***> wrote:
>Not sure why ofbor-eval-package-list-no-aliases fails. The package producing the error works on my system
>![image](https://github.com/NixOS/nixpkgs/assets/7670450/2f4dc6cd-b20f-42ae-9b16-71103cec2a46)
>
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/210685#issuecomment-1546617921
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
