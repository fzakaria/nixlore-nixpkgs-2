From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] ceph: 14.2.9 -> 14.2.10
Date: Thu, 02 Jul 2020 11:11:28 +0000
Message-ID: <91989.c652943596@nixpkgs.nixlore.dev>
In-Reply-To: <91989@nixpkgs.nixlore.dev>
References: <91989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91989#issuecomment-652943596
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, just noticed sambaFull may still be failing here, and that went away on master after a rebase. Trying that here as well, but maybe 20.03 is missing something, investigating.
