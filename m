From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] epkowa: add epson perfection v600 and v37/v370
Date: Sun, 21 Mar 2021 18:21:18 +0000
Message-ID: <117124.c803636142@nixpkgs.nixlore.dev>
In-Reply-To: <117124@nixpkgs.nixlore.dev>
References: <117124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117124#issuecomment-803636142
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it looks like the hash on archive.org is actually correct, and it was indeed a transient failure.

Regarding the original PR:
I'm a bit reluctant to backport something that I cannot test thoroughly (because of the hardware), which is not a bugfix and was merged in unstable only a few days ago. Can this wait, say, at least 2 weeks ?
