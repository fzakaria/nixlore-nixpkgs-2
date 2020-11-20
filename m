From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] python-miio: fix
Date: Fri, 20 Nov 2020 20:07:32 +0000
Message-ID: <102210.c731382695@nixpkgs.nixlore.dev>
In-Reply-To: <102210@nixpkgs.nixlore.dev>
References: <102210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102210#issuecomment-731382695
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've rebased and added a commit that removes the 'broken = true'. Is is okay to add the commit here or should I have that merged to master and then include it here?

Since this doesn't reflect master, yes, it's perfectly find to add another commit. I had it in my initial review as well (it was the last line)

> If the branches have diverged, you may alter the commit or add another commit to ensure that the package is able to still evaluate and build
