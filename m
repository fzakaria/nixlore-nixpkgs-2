From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sublime4: Reintroduce libredirect to fix pkexec invocations
Date: Sun, 23 May 2021 20:49:15 +0000
Message-ID: <124160.c846622568@nixpkgs.nixlore.dev>
In-Reply-To: <124160@nixpkgs.nixlore.dev>
References: <124160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124160#issuecomment-846622568
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is the only way if `sed` does not work as you [describe](https://github.com/NixOS/nixpkgs/pull/124057#discussion_r637529957). It would be nice to have an option for people who cannot use `LD_PRELOAD` and do not need superuser editing.
