From: "NelsonJeppesen" <NelsonJeppesen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glooctl: 1.10.10 -> 1.11.25
Date: Sun, 31 Jul 2022 06:10:16 +0000
Message-ID: <183641.r1056519635@nixpkgs.nixlore.dev>
In-Reply-To: <183641@nixpkgs.nixlore.dev>
References: <183641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183641#pullrequestreview-1056519635
X-GitHub-Login: NelsonJeppesen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

ran 
```
$ nixpkgs-review pr 183641
...
$ glooctl version|grep ver
Client: {"version":"1.11.25"}
```

connected to gloo cluster without issues

Reviewed-by: NelsonJeppesen <NelsonJeppesen@users.noreply.github.com>
