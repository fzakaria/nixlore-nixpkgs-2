From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdude: always build documentation on Linux
Date: Thu, 25 May 2023 04:45:28 +0000
Message-ID: <233836.c1562259178@nixpkgs.nixlore.dev>
In-Reply-To: <233836@nixpkgs.nixlore.dev>
References: <233836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233836#issuecomment-1562259178
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not opposed to always building the docs, I just felt the commit message wasn't addressing the change precisely. I think in terms of big dependencies, runtime dependency bloat is the bigger concern.

Maybe reword the commit message and leave the rest of the patch as is?
