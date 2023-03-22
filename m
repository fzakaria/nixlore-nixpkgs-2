From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Wed, 22 Mar 2023 07:57:49 +0000
Message-ID: <222407.c1479061435@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#issuecomment-1479061435
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IslandUsurper we only support the last 3 versions modulo 4 versions if the latest OTP was "just released", like right now. So rn, we would support 23, 24, 25 and add 26. And we would probably drop 23 after the next nixos release.
