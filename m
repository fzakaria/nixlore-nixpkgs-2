From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packet-sd: enable build on unix
Date: Wed, 16 Dec 2020 19:46:59 +0000
Message-ID: <104604.c746906571@nixpkgs.nixlore.dev>
In-Reply-To: <104604@nixpkgs.nixlore.dev>
References: <104604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104604#issuecomment-746906571
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message looks good to me. It's also fairly trivial to figure out why someone would add more platforms to a `meta` of a drv - it works there and they want to use it.
