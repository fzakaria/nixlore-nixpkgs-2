From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kluctl: init at 2.16.0
Date: Sun, 18 Sep 2022 20:19:10 +0000
Message-ID: <191560.c1250379671@nixpkgs.nixlore.dev>
In-Reply-To: <191560@nixpkgs.nixlore.dev>
References: <191560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191560#issuecomment-1250379671
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ofborg build [fails](https://logs.nix.ci/?key=nixos/nixpkgs.191560&attempt_id=4810574b-bd03-44e4-bc77-6adb9f9df7dc) with the same error. You can try rebasing master to your branch if its not already. Regenerating input hashes could also help.
