From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skawarePackages: add man page documentation ports
Date: Thu, 18 Feb 2021 20:51:22 +0000
Message-ID: <113118.c781626568@nixpkgs.nixlore.dev>
In-Reply-To: <113118@nixpkgs.nixlore.dev>
References: <113118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113118#issuecomment-781626568
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sooo, my problem with this manpage project is that the manpages are not automatically generated from the official upstream docs, but handwritten. So I’m unsure how good they are tbh, and how long they are going to be kept up-to-date with upstream releases. 
e.g. for the last upstream release it took quite a while for them to be updated. In that case, what should we do, distribute out-of-date manpages?
