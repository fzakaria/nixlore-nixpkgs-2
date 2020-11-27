From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu: use shared libslirp instead of vendored
Date: Fri, 27 Nov 2020 15:41:10 +0000
Message-ID: <101608.c734890490@nixpkgs.nixlore.dev>
In-Reply-To: <101608@nixpkgs.nixlore.dev>
References: <101608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101608#issuecomment-734890490
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<s>Can we pick this up, please? If we had merged this we'd not be affected by CVE-2020-29129.</s>

My bad, libslirp is affected, not QEMU itself. But I still believe *this* is a good idea.
