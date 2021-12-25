From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: 2.8.0.beta9 -> 2.8.0.beta10; update plugins
Date: Sat, 25 Dec 2021 14:08:47 +0000
Message-ID: <151650.c1001022270@nixpkgs.nixlore.dev>
In-Reply-To: <151650@nixpkgs.nixlore.dev>
References: <151650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151650#issuecomment-1001022270
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that sounds like the cause. It's a bit interesting that we had aarch64 support before upstream, and a bit ironic that when they introduced it, it broke for us :)
