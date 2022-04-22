From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: switch to python3
Date: Fri, 22 Apr 2022 08:21:58 +0000
Message-ID: <169684.c1106180104@nixpkgs.nixlore.dev>
In-Reply-To: <169684@nixpkgs.nixlore.dev>
References: <169684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169684#issuecomment-1106180104
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In principle great, but for some reason this broke the `x86_64-darwin`-build. I think this used to work:
https://hydra.nixos.org/build/174137098

Do you understand why?
