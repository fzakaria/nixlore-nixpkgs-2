From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aioamqp: fix dependency pamqp
Date: Sat, 08 May 2021 05:46:24 +0000
Message-ID: <122156.r654961403@nixpkgs.nixlore.dev>
In-Reply-To: <122156@nixpkgs.nixlore.dev>
References: <122156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122156#pullrequestreview-654961403
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather apply the bump patch, and have something that works for users regardless of other packages which also may use pamqp.
