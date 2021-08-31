From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellij: 0.15.0 -> 0.16.0
Date: Tue, 31 Aug 2021 12:31:32 +0000
Message-ID: <136281.c909193397@nixpkgs.nixlore.dev>
In-Reply-To: <136281@nixpkgs.nixlore.dev>
References: <136281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136281#issuecomment-909193397
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0x4A6F for some reason on this commit the shell completion files in the build output are empty but `result/bin/zellij setup --generate-completion bash` prints the correct completion scripts
