From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [20.09] Staging next
Date: Wed, 11 Nov 2020 19:03:21 +0000
Message-ID: <102662.c725603726@nixpkgs.nixlore.dev>
In-Reply-To: <102662@nixpkgs.nixlore.dev>
References: <102662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102662#issuecomment-725603726
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> if the output hash is the same as in the previous evaluation

However, if it looks up by drv globally rather than previous job, it will still be bad.

> _might_

I'm a bit tired of this whole hydra timeout exercise tbh, but I appreciate the input.
