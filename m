From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add isMachO helper function
Date: Fri, 17 Sep 2021 16:37:25 +0000
Message-ID: <133808.c921932547@nixpkgs.nixlore.dev>
In-Reply-To: <133808@nixpkgs.nixlore.dev>
References: <133808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133808#issuecomment-921932547
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 
I must say I don't understand why it has to be done this way. A perfectly valid bash code is removed for the sake of covering up bugs in experimental code. This is putting the burden on the wrong shoulders.
