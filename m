From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binaryen: 109 -> 111
Date: Thu, 05 Jan 2023 03:05:47 +0000
Message-ID: <209122.c1371729732@nixpkgs.nixlore.dev>
In-Reply-To: <209122@nixpkgs.nixlore.dev>
References: <209122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209122#issuecomment-1371729732
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR will not work unless additional work is done to backport the binaryen bumps to emscripten. @RaitoBezarius I'll try that out a little and see if it can either go here or possibly sneak in to #206005 (unless that's getting merged in the near future!)
