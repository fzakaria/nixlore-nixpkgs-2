From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release-cross: remove android
Date: Sat, 27 Feb 2021 23:00:14 +0000
Message-ID: <111255.c787200742@nixpkgs.nixlore.dev>
In-Reply-To: <111255@nixpkgs.nixlore.dev>
References: <111255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111255#issuecomment-787200742
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer do you know if we can we work around this by splitting up the toolchain into multiple outputs? Or does Hydra consider all outputs combined for the size limit?
