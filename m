From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some nixos-rebuild lints
Date: Mon, 29 Nov 2021 03:17:30 +0000
Message-ID: <147449.c981253703@nixpkgs.nixlore.dev>
In-Reply-To: <147449@nixpkgs.nixlore.dev>
References: <147449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147449#issuecomment-981253703
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the auto-request for reviews intentional or caused by the momentary massive diff between this branch and the target branch when switching from `NixOS:staging` to `NixOS:master`? If so, I'm sorry. And is it even possible to change the target branch without causing a notification storm? I tried changing the target branch a couple of seconds after pushing the rebased branch, and I don't expect there's any way to atomically change the target branch while pushing.
