From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] particl-core: 0.19.2.20 -> 0.19.2.22
Date: Thu, 11 Aug 2022 00:16:29 +0000
Message-ID: <186000.c1211429363@nixpkgs.nixlore.dev>
In-Reply-To: <186000@nixpkgs.nixlore.dev>
References: <186000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186000#issuecomment-1211429363
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not actually broken on darwin

Result of `nixpkgs-review pr 186000` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- particl-core

It works fine too. PR to unbreak it https://github.com/NixOS/nixpkgs/pull/186043
