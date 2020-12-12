From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh-copy-id: misplaced subshell closing parenthesis leads to misparsed heredoc
Date: Sat, 12 Dec 2020 04:17:38 +0000
Message-ID: <104223.c743699208@nixpkgs.nixlore.dev>
In-Reply-To: <104223@nixpkgs.nixlore.dev>
References: <104223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104223#issuecomment-743699208
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as this appears to have been fixed with https://github.com/NixOS/nixpkgs/pull/104254 and backported to 20.09 in https://github.com/NixOS/nixpkgs/pull/106019, please comment if something is still missing.
