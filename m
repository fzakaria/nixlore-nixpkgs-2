From: "jboynyc" <jboynyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/restic: rcloneConfig not applied if there is no rcloneConfigFile
Date: Mon, 13 Mar 2023 08:35:55 +0000
Message-ID: <220869.c1465715532@nixpkgs.nixlore.dev>
In-Reply-To: <220869@nixpkgs.nixlore.dev>
References: <220869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220869#issuecomment-1465715532
X-GitHub-Login: jboynyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, very helpful! I guess there's no bug then, so I'll close this issue.

I saw the warning about secrets in the store, but since this is a server that only I use, I wasn't concerned. Config file outside the store makes sense though.
