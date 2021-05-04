From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_78: fix build on armv7l
Date: Tue, 04 May 2021 13:44:26 +0000
Message-ID: <114942.c831953240@nixpkgs.nixlore.dev>
In-Reply-To: <114942@nixpkgs.nixlore.dev>
References: <114942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114942#issuecomment-831953240
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this with https://github.com/NixOS/nixpkgs/pull/121693 and https://github.com/NixOS/nixpkgs/commit/b3640e024f01453b3c4f720135dc6cff529da8ab reverted (see https://github.com/NixOS/nixpkgs/issues/107386) - it builds.
