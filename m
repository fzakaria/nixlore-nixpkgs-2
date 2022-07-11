From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_enarx: init at 5.19-rc5-enarx-5
Date: Mon, 11 Jul 2022 11:37:22 +0000
Message-ID: <181081.c1180302297@nixpkgs.nixlore.dev>
In-Reply-To: <181081@nixpkgs.nixlore.dev>
References: <181081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181081#issuecomment-1180302297
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not keen on adding new kernels for niche features. What's the upstreaming status of this work?

AMD are actively working on it, not sure about Intel. @jarkkojs perhaps you could comment on the Intel SGX status?

In any case, it's very unlikely that these patches will be merged upstream in near future, there are quite a few changes.
