From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/network-interfaces: fix too restrictive assertion on DHCP for bridges
Date: Fri, 21 Aug 2020 18:22:47 +0000
Message-ID: <95916.c678426245@nixpkgs.nixlore.dev>
In-Reply-To: <95916@nixpkgs.nixlore.dev>
References: <95916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95916#issuecomment-678426245
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to rebase onto master
```
git rebase --onto=origin/master HEAD~N  # replace N with number of commits
git push ... ... --force
```
