From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: Use rsync to speed up source merging
Date: Sat, 10 Jul 2021 04:01:01 +0000
Message-ID: <129809.c877558830@nixpkgs.nixlore.dev>
In-Reply-To: <129809@nixpkgs.nixlore.dev>
References: <129809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129809#issuecomment-877558830
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Hmm it fails building GHC looking for `<machine/arch.h>`, which makes it sound like the headers got messed up.~~

Fixed now.
