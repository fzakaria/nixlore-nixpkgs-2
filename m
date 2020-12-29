From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-completion: fix build on darwin (#107768)
Date: Tue, 29 Dec 2020 17:33:58 +0000
Message-ID: <107813.r559632705@nixpkgs.nixlore.dev>
In-Reply-To: <107813@nixpkgs.nixlore.dev>
References: <107813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107813#pullrequestreview-559632705
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

package outputs are the same
```
[09:33:02] jon@nixos ~/projects/nixpkgs (master)
$ diff new.txt old.txt
[09:33:06] jon@nixos ~/projects/nixpkgs (master)
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
