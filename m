From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.lenovo-legion: init at 2023-04-02-16-53-51
Date: Fri, 28 Apr 2023 12:56:11 +0000
Message-ID: <228506.c1527523291@nixpkgs.nixlore.dev>
In-Reply-To: <228506@nixpkgs.nixlore.dev>
References: <228506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228506#issuecomment-1527523291
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The .desktop file and icon seems to work now. When starting it asks for elevated privileges (which is expected) but it never starts after providing the password. Not sure how to debug this further, any ideas?

Other than that this should be good to go.
