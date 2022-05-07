From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove stdenv adapter cruft
Date: Sat, 07 May 2022 19:39:23 +0000
Message-ID: <171982.r965358703@nixpkgs.nixlore.dev>
In-Reply-To: <171982@nixpkgs.nixlore.dev>
References: <171982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171982#pullrequestreview-965358703
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, the trace is what we did when we deprecated `stdenv.lib` and that eased migration since we got pings from different projects that saw the message.

Reviewed-by: siraben <siraben@users.noreply.github.com>
