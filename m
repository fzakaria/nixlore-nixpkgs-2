From: "benmotyka" <benmotyka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest ansible fails to run with "unsupported locale setting"
Date: Fri, 14 Jul 2023 17:27:45 +0000
Message-ID: <223151.c1636164952@nixpkgs.nixlore.dev>
In-Reply-To: <223151@nixpkgs.nixlore.dev>
References: <223151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223151#issuecomment-1636164952
X-GitHub-Login: benmotyka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

export LC_ALL="C.UTF-8" helped me on Arch Linux
