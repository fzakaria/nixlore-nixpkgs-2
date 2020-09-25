From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: 6.1.10 -> 6.1.14
Date: Fri, 25 Sep 2020 10:39:57 +0000
Message-ID: <97411.c698858354@nixpkgs.nixlore.dev>
In-Reply-To: <97411@nixpkgs.nixlore.dev>
References: <97411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97411#issuecomment-698858354
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just fixed the `virtio` support that was originally disabled by @Magicloud due to a misconfigured tarball from upstream. Currently running the VM test locally, after that I'll merge!
