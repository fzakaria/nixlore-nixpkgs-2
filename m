From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtcqs: init at 0.6.2
Date: Mon, 09 Jun 2025 07:17:37 +0000
Message-ID: <260371.c2954905932@nixpkgs.nixlore.dev>
In-Reply-To: <260371@nixpkgs.nixlore.dev>
References: <260371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260371#issuecomment-2954905932
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks abandoned; I'll give it a quick shot building from source.

Update: Looks like [the FOSS fork of pysimplegui](https://github.com/spyoungtech/FreeSimpleGUI) is alive and well. I've filed an [issue to migrate upstream](https://codeberg.org/rtcqs/rtcqs/issues/32), but I don't think I'll have time to either patch rtcqs to use FreeSimpleGUI, or to package both FreeSimpleGUI and rtcqs on nixpkgs any time soon (I'm not familiar with either code base).
