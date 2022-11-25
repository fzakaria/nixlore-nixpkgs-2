From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel: only use python3
Date: Fri, 25 Nov 2022 19:35:21 +0000
Message-ID: <202800.r1194732293@nixpkgs.nixlore.dev>
In-Reply-To: <202800@nixpkgs.nixlore.dev>
References: <202800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202800#pullrequestreview-1194732293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Anything that depends on python2 would be broken but better than everything being broken when marking python2 as insecure.

Reviewed-by: SuperSandro2000 <SuperSandro2000@users.noreply.github.com>
