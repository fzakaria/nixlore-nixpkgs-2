From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb: unable to find support binaries directory on darwin
Date: Sun, 05 May 2024 01:43:44 +0000
Message-ID: <252838.c2094542292@nixpkgs.nixlore.dev>
In-Reply-To: <252838@nixpkgs.nixlore.dev>
References: <252838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252838#issuecomment-2094542292
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created https://github.com/NixOS/nixpkgs/pull/309165. It doesn’t exhibit the `lldb-argdumper` problem, but it also doesn’t seem to work. It may be that this is as good as it can get without the requisite entitlements.
