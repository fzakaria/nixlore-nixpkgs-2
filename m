From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake: 1.16.2 -> 1.16.3
Date: Wed, 25 Nov 2020 18:10:44 +0000
Message-ID: <104624.r538746541@nixpkgs.nixlore.dev>
In-Reply-To: <104624@nixpkgs.nixlore.dev>
References: <104624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104624#pullrequestreview-538746541
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

doesn't appear to have any breaking changes http://savannah.gnu.org/forum/forum.php?forum_id=9862
was able to build python38
```
$ nixpkgs-review pr --package python38 104624
...
https://github.com/NixOS/nixpkgs/pull/104624
1 package built:
python38
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
