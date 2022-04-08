From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmoji has started taking forever to build.
Date: Fri, 08 Apr 2022 18:00:32 +0000
Message-ID: <167869.c1093143692@nixpkgs.nixlore.dev>
In-Reply-To: <167869@nixpkgs.nixlore.dev>
References: <167869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167869#issuecomment-1093143692
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `git bisect` d41fcfc34e327d0c09fd0770e56d0de4bf357797 is the first bad commit. That isn't particularly helpful.
