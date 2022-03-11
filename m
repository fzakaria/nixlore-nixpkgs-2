From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.unicode-show: remove broken marker
Date: Fri, 11 Mar 2022 13:30:27 +0000
Message-ID: <163671.c1065115027@nixpkgs.nixlore.dev>
In-Reply-To: <163671@nixpkgs.nixlore.dev>
References: <163671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163671#issuecomment-1065115027
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> On 11. Mar 2022, at 14:17, Profpatsch ***@***.***> wrote:
> 
> It compiles just fine? Strange.

It broke at some point (intermittently apparently) and remained so as we’d need to (regularly) build all 10000 broken packages to see if they fixed themselves or not.
