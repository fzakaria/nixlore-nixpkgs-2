From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: fix wrong localstatedir
Date: Wed, 24 Feb 2021 15:50:28 +0000
Message-ID: <114017.c785172659@nixpkgs.nixlore.dev>
In-Reply-To: <114017@nixpkgs.nixlore.dev>
References: <114017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114017#issuecomment-785172659
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test seems to pass without any error or warning. Though I had to build it with ccache, as I couldn't wait 2h for each build. Now it takes ~10min. I think it's ready for reviewing.
