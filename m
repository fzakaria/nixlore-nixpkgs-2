From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.docplex: 2.21.207 -> 2.22.213
Date: Fri, 17 Sep 2021 23:14:39 +0000
Message-ID: <138235.c922128768@nixpkgs.nixlore.dev>
In-Reply-To: <138235@nixpkgs.nixlore.dev>
References: <138235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138235#issuecomment-922128768
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failures confirmed locally. Need to do some investigating why qiskit-aqua is failing, it is failing locally on master for me. That said, this could probably be merged b/c this isn't causing the failure.
