From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_:otter:_NixOS_23.05_=E2=80=94_Feature_Freeze_&_Release_Bloc?= =?utf-8?q?kers?=
Date: Thu, 06 Apr 2023 03:28:01 +0000
Message-ID: <224457.c1498441435@nixpkgs.nixlore.dev>
In-Reply-To: <224457@nixpkgs.nixlore.dev>
References: <224457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224457#issuecomment-1498441435
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not aware of blockers for documentation. @pennae has been doing a lot of work on manual rendering and might have something to say about the state of that.

as far as we can tell manual rendering is in a stable state for both values of `documentation.nixos.options.allowDocBook`. https://github.com/NixOS/nixpkgs/pull/220116 would be nice to have but is in no way critical for the release.
