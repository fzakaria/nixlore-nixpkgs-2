From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mill: removing MILL_VERSION variable
Date: Fri, 13 Nov 2020 20:06:19 +0000
Message-ID: <103736.c727005509@nixpkgs.nixlore.dev>
In-Reply-To: <103736@nixpkgs.nixlore.dev>
References: <103736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103736#issuecomment-727005509
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think you should use `--set-default` instead?
https://github.com/NixOS/nixpkgs/blob/6e9b71f0e197a8e15a7b70eab6060147fa4ecaca/pkgs/build-support/setup-hooks/make-wrapper.sh#L18-L19
