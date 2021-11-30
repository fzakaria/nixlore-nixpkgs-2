From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/github-runner: `!` for `ExecStartPre=`, always clean up token
Date: Tue, 30 Nov 2021 22:34:54 +0000
Message-ID: <148047.c983081012@nixpkgs.nixlore.dev>
In-Reply-To: <148047@nixpkgs.nixlore.dev>
References: <148047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148047#issuecomment-983081012
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, same issue, thanks for checking the PR so quickly!

I guess I got excited about the `!` prefix too earlier; it doesn't do what I thought it would. Closing. I'm going to implement another approach.
