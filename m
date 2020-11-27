From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megapixels: init at 0.14.0
Date: Fri, 27 Nov 2020 20:17:52 +0000
Message-ID: <98479.c734973826@nixpkgs.nixlore.dev>
In-Reply-To: <98479@nixpkgs.nixlore.dev>
References: <98479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98479#issuecomment-734973826
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I've bump it to the latest release without the hdr-plus dependency & tested build on x86_64-linux (doesn't run properly, not its intended environment). Building on my phone takes too long for me right now, but the only difference to what I'm using there is the optional hdr-plus dependency so I assume it'd run, just with worse image quality.
