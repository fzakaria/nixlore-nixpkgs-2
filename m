From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: Avoid absolute path to fix autostart
Date: Sat, 25 Jun 2022 11:45:44 +0000
Message-ID: <178880.c1166265158@nixpkgs.nixlore.dev>
In-Reply-To: <178880@nixpkgs.nixlore.dev>
References: <178880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178880#issuecomment-1166265158
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the integration test failures with 2b5b8b4, so whatever broke integration tests is in `master` already.
https://github.com/NixOS/nixpkgs/pull/178880/checks?check_run_id=7053450737
https://github.com/NixOS/nixpkgs/pull/178880/checks?check_run_id=7053444819
