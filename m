From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdtoolkit: init at 3.3.1
Date: Fri, 18 Feb 2022 22:25:27 +0000
Message-ID: <160040.c1045276042@nixpkgs.nixlore.dev>
In-Reply-To: <160040@nixpkgs.nixlore.dev>
References: <160040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160040#issuecomment-1045276042
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code looks good :blush: 

Just a few issues with the commits, could you rename them to something like this?
```bash
* maintainers: add shiryel # first
* gdtoolkit: init at 3.3.1 # second
```
That way you can also include the `meta.maintainers` addition in the original commit, since we want to have every commit building/abiding guidelines.
