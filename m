From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: init at 1.10.0 (resurrected)
Date: Tue, 03 May 2022 19:53:58 +0000
Message-ID: <155058.c1116512658@nixpkgs.nixlore.dev>
In-Reply-To: <155058@nixpkgs.nixlore.dev>
References: <155058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155058#issuecomment-1116512658
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fixed the merge conflicts and enabled the python bindings in [master...kevinmehall:onnxruntime](https://github.com/NixOS/nixpkgs/compare/master...kevinmehall:onnxruntime).
> 
> I also started looking at updating to onnxruntime 1.11.1 -- looks like that will require a oneDNN version bump, and a patch to make it use preinstalled Abseil instead of downloading it.

Looks like @puffnfresh is missing in action. :) I guess he wouldn't mind if you open a new PR and we get this merged over there.
