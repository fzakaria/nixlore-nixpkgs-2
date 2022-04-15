From: "ifd3f" <ifd3f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Fri, 15 Apr 2022 22:49:45 +0000
Message-ID: <166858.c1100453189@nixpkgs.nixlore.dev>
In-Reply-To: <166858@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#issuecomment-1100453189
X-GitHub-Login: ifd3f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added another NixOS test for when we set `useQemu = true` on the package. It's the same as the regular one for now, but we can add VM tests into it if we eventually upload certain files to the server.
