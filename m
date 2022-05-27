From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv's linuxHeaders (or allowedRequisites) incorrect in the presence of overlays overriding glibc
Date: Fri, 27 May 2022 18:33:09 +0000
Message-ID: <174236.c1139927031@nixpkgs.nixlore.dev>
In-Reply-To: <174236@nixpkgs.nixlore.dev>
References: <174236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174236#issuecomment-1139927031
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 do you think there's a bug here? Or is the above the desired behavior of `stdenvOverrides` and/or `stdenv/linux`?
