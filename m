From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn: 8.7.0
Date: Thu, 09 Feb 2023 20:10:54 +0000
Message-ID: <215226.c1424749079@nixpkgs.nixlore.dev>
In-Reply-To: <215226@nixpkgs.nixlore.dev>
References: <215226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215226#issuecomment-1424749079
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not against adding cuDNN 8.7.0 as well, but we will be wanting to cull old CUDA versions at some point. the maintenance burden is just too high. is there a reason you need CUDA 10.2 in particular?
