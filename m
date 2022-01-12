From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.qiskit: 0.32.1 -> 0.34.1
Date: Wed, 12 Jan 2022 22:13:47 +0000
Message-ID: <154811.c1011499112@nixpkgs.nixlore.dev>
In-Reply-To: <154811@nixpkgs.nixlore.dev>
References: <154811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154811#issuecomment-1011499112
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on #154720 for clean build. ``python39Packages.qiskit`` built fine with that commit locally, upstream packages of this PR fail on ``python 3.10``.
