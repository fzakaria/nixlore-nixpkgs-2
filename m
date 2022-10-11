From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libxml2: enable strictDeps and enable pythonSupport when cross
Date: Tue, 11 Oct 2022 07:40:27 +0000
Message-ID: <194941.c1274230254@nixpkgs.nixlore.dev>
In-Reply-To: <194941@nixpkgs.nixlore.dev>
References: <194941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194941#issuecomment-1274230254
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤷‍♀ I guess it is fine then.

Compared py and out outputs of libxml2 and libxslt on non-cross before 
and after with diffoscope and looks like it is a no-op.

On Fri, Oct 7 2022 at 15:04:07 -07:00:00, Artturi 
***@***.***> wrote:
>> Maybe I misremembered and it was actually libxslt that had the 
>> Python issues.
>> 
> Nope
> 1c93ab3
> 
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> You are receiving this because your review was requested.Message ID: 
> ***@***.***>
>
