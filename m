From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"lib/trivial:_fix_'error:_cannot_decode_?= =?utf-8?q?virtual_path_'/nix/sto=E2=80=A6?=
Date: Tue, 22 Nov 2022 17:40:07 +0000
Message-ID: <202370.r1190524245@nixpkgs.nixlore.dev>
In-Reply-To: <202370@nixpkgs.nixlore.dev>
References: <202370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202370#pullrequestreview-1190524245
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yay, now it can unblock my updates of the unstable channel :slightly_smiling_face: 

And I agree with @maxeaubrey, maybe this could be based on state version or something?

Otherwise, if this change should be pushed for all of a sudden. It **should** at least be documented in the release notes that this is an intended change.

Reviewed-by: etu <etu@users.noreply.github.com>
