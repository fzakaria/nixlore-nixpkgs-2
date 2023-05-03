From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_ryujinx_1.1.733_=E2=86=92_1.1.747?=
Date: Wed, 03 May 2023 22:01:47 +0000
Message-ID: <229755.c1533809336@nixpkgs.nixlore.dev>
In-Reply-To: <229755@nixpkgs.nixlore.dev>
References: <229755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229755#issuecomment-1533809336
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An update to this package will require updating deps.nix using the script (a process I'm unfamiliar with) and changing the testProjectFile attribute because all of the source was moved into the src/ directory.  Other than that and updating the source, no other changes to the derivation should be necessary
