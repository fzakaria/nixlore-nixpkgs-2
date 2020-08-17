From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: init at 0.4.1
Date: Mon, 17 Aug 2020 12:11:50 +0000
Message-ID: <95225.c674844653@nixpkgs.nixlore.dev>
In-Reply-To: <95225@nixpkgs.nixlore.dev>
References: <95225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95225#issuecomment-674844653
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu so I imagine you are using an nvidia gpu? also would love to know what you tried to run with it? easiest to test is imo `vkcube` which comes with `vulkan-tools`. 32bit applications in this version of mangohud require to be run with `mangohud.x86`
