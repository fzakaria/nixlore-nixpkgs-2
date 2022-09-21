From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: Fix STEP format support
Date: Wed, 21 Sep 2022 11:54:16 +0000
Message-ID: <191824.c1253599717@nixpkgs.nixlore.dev>
In-Reply-To: <191824@nixpkgs.nixlore.dev>
References: <191824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191824#issuecomment-1253599717
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into whether we can move it out into a better location.

https://github.com/prusa3d/PrusaSlicer/blob/stable/src/libslic3r/Format/STEP.cpp#L38-L43
