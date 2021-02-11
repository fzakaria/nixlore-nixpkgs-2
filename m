From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sam-cli: 1.6.2 -> 1.14.0
Date: Thu, 11 Feb 2021 20:59:50 +0000
Message-ID: <104782.c777785775@nixpkgs.nixlore.dev>
In-Reply-To: <104782@nixpkgs.nixlore.dev>
References: <104782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104782#issuecomment-777785775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the remaining task is simply to delete this one line?
> 
> ```
>       --replace "serverlessrepo==0.1.9" "serverlessrepo~=0.1.9" \
> ```

I think so.
