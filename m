From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_:otter:_NixOS_23.05_=E2=80=94_Feature_Freeze_&_Release_Bloc?= =?utf-8?q?kers?=
Date: Mon, 03 Apr 2023 10:51:11 +0000
Message-ID: <224457.c1494098685@nixpkgs.nixlore.dev>
In-Reply-To: <224457@nixpkgs.nixlore.dev>
References: <224457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224457#issuecomment-1494098685
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BEAM: No blockers. OTP 26 will probably drop after the cutoff, but that is not a problem, people can use nixpkgs directly for this. There is probably a critical patch coming through, for all last 3 versions, but it should be through before the freeze. Not security, just a nasty bug fix. Not announced yet, don't ask how I know about it. But we will backport it anyway if need be.
