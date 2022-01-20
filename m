From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkShell broken when no nixpkgs flake or in NIX_PATH, and system's bash < 4.4
Date: Thu, 20 Jan 2022 13:53:46 +0000
Message-ID: <155706.c1017525584@nixpkgs.nixlore.dev>
In-Reply-To: <155706@nixpkgs.nixlore.dev>
References: <155706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155706#issuecomment-1017525584
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually the best might be to just ignore errors on that command. Probably add a comment to remove that when centos7 goes end of life.
