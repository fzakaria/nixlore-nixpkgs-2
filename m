From: "arcuru" <arcuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Long wifi interface name crashes wpa_supplicant
Date: Tue, 15 Feb 2022 17:12:30 +0000
Message-ID: <154616.c1040548029@nixpkgs.nixlore.dev>
In-Reply-To: <154616@nixpkgs.nixlore.dev>
References: <154616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154616#issuecomment-1040548029
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like wpa_supplicant was updated to version 2.10 in https://github.com/NixOS/nixpkgs/commit/738ff6b30cf2232d12cbc1c4f4d029b76a2a099e, which contains the fix.
