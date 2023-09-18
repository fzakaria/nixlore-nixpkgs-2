From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pipewire 0.3.80
Date: Mon, 18 Sep 2023 07:22:59 +0000
Message-ID: <255104.c1722874039@nixpkgs.nixlore.dev>
In-Reply-To: <255104@nixpkgs.nixlore.dev>
References: <255104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255104#issuecomment-1722874039
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposed unbreaking the build on `x86_32` by forcing `-msse2` on webrtc as https://github.com/NixOS/nixpkgs/pull/255833
