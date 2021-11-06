From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix replaceStdenv evaluation: avoid infinite recursion
Date: Sat, 06 Nov 2021 09:08:08 +0000
Message-ID: <144747.c962422355@nixpkgs.nixlore.dev>
In-Reply-To: <144747@nixpkgs.nixlore.dev>
References: <144747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144747#issuecomment-962422355
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately coreutils requires automake.
This patch needs to be modified.
