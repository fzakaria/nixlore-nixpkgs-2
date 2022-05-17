From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot Install redpanda
Date: Tue, 17 May 2022 00:49:05 +0000
Message-ID: <172784.c1128283524@nixpkgs.nixlore.dev>
In-Reply-To: <172784@nixpkgs.nixlore.dev>
References: <172784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172784#issuecomment-1128283524
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I tested today on linux and it seems to be an upstream issue.
I've opened an issue in redpanda upstream, I'll update you when they come back to me.
On darwin this is working fine, but it seems that on linux their release is wrong.
I've tried to work with the upstream release directly https://github.com/redpanda-data/redpanda/releases
and couldn't make it work on linux.
If you find out how to use it on linux, I'm interested.
