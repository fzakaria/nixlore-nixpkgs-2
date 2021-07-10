From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] nixos-option: init at <unversioned>
Date: Sat, 10 Jul 2021 10:30:05 +0000
Message-ID: <129779.c877614356@nixpkgs.nixlore.dev>
In-Reply-To: <129779@nixpkgs.nixlore.dev>
References: <129779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129779#issuecomment-877614356
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Fair enough, I've added a backwards compatibility shim in the above PR. It's against master and can be included in an potential backport.

Will close this and create a new backport PR with both commits once merged to master.
