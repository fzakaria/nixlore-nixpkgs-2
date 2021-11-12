From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.05] tonelib-jam: init at 4.7.0 && tonelib-zoom init at 4.3.1 && tonelib-gfx init at 4.7.0
Date: Fri, 12 Nov 2021 08:49:35 +0000
Message-ID: <144643.c966927681@nixpkgs.nixlore.dev>
In-Reply-To: <144643@nixpkgs.nixlore.dev>
References: <144643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144643#issuecomment-966927681
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Each commit should be referencing the commit which landed in master
> 
> > Namely, you should be doing git cherry-pick -x  from a commit that has already landed in master. If the branches have diverged, you may alter the commit or add another commit to ensure that the package is able to still evaluate and build

ok
