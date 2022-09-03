From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.56 -> 0.3.57
Date: Sat, 03 Sep 2022 14:30:39 +0000
Message-ID: <189591.c1236130912@nixpkgs.nixlore.dev>
In-Reply-To: <189591@nixpkgs.nixlore.dev>
References: <189591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189591#issuecomment-1236130912
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated libcamera. libjpeg is only used by the Android bits, which we don't build.
