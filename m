From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel 5.10.5 hardened: error build
Date: Thu, 07 Jan 2021 19:00:34 +0000
Message-ID: <108707.c756314612@nixpkgs.nixlore.dev>
In-Reply-To: <108707@nixpkgs.nixlore.dev>
References: <108707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108707#issuecomment-756314612
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I built 5.10.4.
This is what is causing the issue: https://github.com/anthraxx/linux-hardened/commit/4f2e377850d06ee5352cf0d7def0d75a0fd01a3b
