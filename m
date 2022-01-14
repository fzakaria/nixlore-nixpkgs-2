From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.unittest2: only return null
Date: Fri, 14 Jan 2022 20:14:49 +0000
Message-ID: <154650.c1013444385@nixpkgs.nixlore.dev>
In-Reply-To: <154650@nixpkgs.nixlore.dev>
References: <154650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154650#issuecomment-1013444385
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This only rebuilds 128 packages. I think we can manage to fully remove it from those packages.

let me do another review, and see if I missed any packages which explicitly mention it
