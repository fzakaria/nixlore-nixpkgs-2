From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing `steam` on 21.05 results in getting a `package is broken` message
Date: Tue, 19 Apr 2022 02:06:01 +0000
Message-ID: <148628.c1101920515@nixpkgs.nixlore.dev>
In-Reply-To: <148628@nixpkgs.nixlore.dev>
References: <148628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148628#issuecomment-1101920515
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nativeOnly was removed in master. However, 21.05 and 21.11 still have it... I'll close this as it's going to be a non-issue in 22.05
