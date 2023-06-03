From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Sat, 03 Jun 2023 19:58:26 +0000
Message-ID: <222536.c1575164876@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1575164876
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good points, I'll have a look at the linked commit regarding blank lines and add some `mkChangedOptionModule`. But I do believe that I already moved the release notes to 23.11 last time I pushed.

Although I will probably have to update them again to to new conflicts (the 23.11 notes were still quite empty when I moved them).
