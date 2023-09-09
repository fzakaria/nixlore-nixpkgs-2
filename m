From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_srb2_2.2.11_=E2=86=92_2.2.13?=
Date: Sat, 09 Sep 2023 04:55:54 +0000
Message-ID: <254167.c1712414964@nixpkgs.nixlore.dev>
In-Reply-To: <254167@nixpkgs.nixlore.dev>
References: <254167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254167#issuecomment-1712414964
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there were a bunch of CMake changes so the build needs to be changed. See: https://git.do.srb2.org/STJr/SRB2/-/merge_requests/2075

Not sure how to make this work in Nix yet so it might take some time before I figure things out.
