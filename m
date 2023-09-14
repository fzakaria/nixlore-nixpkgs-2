From: "georgefst" <georgefst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemctl --user` is broken in tests
Date: Thu, 14 Sep 2023 22:02:19 +0000
Message-ID: <183629.c1720212492@nixpkgs.nixlore.dev>
In-Reply-To: <183629@nixpkgs.nixlore.dev>
References: <183629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183629#issuecomment-1720212492
X-GitHub-Login: georgefst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This workaround also seems to be causing relevant units not to be automatically restarted after a system rebuild.
