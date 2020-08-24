From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcanist: copy directly from $PWD to pick up any applied patches
Date: Mon, 24 Aug 2020 12:43:58 +0000
Message-ID: <95879.c679103849@nixpkgs.nixlore.dev>
In-Reply-To: <95879@nixpkgs.nixlore.dev>
References: <95879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95879#issuecomment-679103849
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah xhpast is built and installed a line above. We def don't wanna intermediate build artifacts in the output.
