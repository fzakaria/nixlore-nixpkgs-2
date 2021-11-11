From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/borgbackup: Borgbackup retry
Date: Thu, 11 Nov 2021 20:46:28 +0000
Message-ID: <99196.r804198702@nixpkgs.nixlore.dev>
In-Reply-To: <99196@nixpkgs.nixlore.dev>
References: <99196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99196#pullrequestreview-804198702
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to have a test case in which the server machine is started after the job is started for the first time in order to test whether the job is actually restarted.
