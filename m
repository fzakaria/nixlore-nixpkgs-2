From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: torchvision does not build with `cudaSupport = true` override
Date: Sat, 11 Mar 2023 23:10:19 +0000
Message-ID: <220586.c1465046563@nixpkgs.nixlore.dev>
In-Reply-To: <220586@nixpkgs.nixlore.dev>
References: <220586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220586#issuecomment-1465046563
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe assert torch.cudaSupport is more explicit? Idk
