From: "Xe" <Xe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] discord: 0.0.12 -> 0.0.13
Date: Fri, 04 Dec 2020 23:00:08 +0000
Message-ID: <105917.c739067226@nixpkgs.nixlore.dev>
In-Reply-To: <105917@nixpkgs.nixlore.dev>
References: <105917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105917#issuecomment-739067226
X-GitHub-Login: Xe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add `libdrm` and `mesa` to the libPath or this will fail on launch.
