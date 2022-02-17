From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncoid user doesn't get dataset permissions
Date: Thu, 17 Feb 2022 19:19:43 +0000
Message-ID: <160403.c1043326998@nixpkgs.nixlore.dev>
In-Reply-To: <160403@nixpkgs.nixlore.dev>
References: <160403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160403#issuecomment-1043326998
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation!

With further investigations, I've concluded that my problem is that my account plan @ Rsync.net doesn't support `zfs send` and `zfs receive`.
