From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ceph build broken in unstable
Date: Fri, 20 Nov 2020 00:09:23 +0000
Message-ID: <104047.c730715499@nixpkgs.nixlore.dev>
In-Reply-To: <104047@nixpkgs.nixlore.dev>
References: <104047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104047#issuecomment-730715499
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could do a PR to fix it, but it would have to target staging, as it affects `buildPythonPackage`
