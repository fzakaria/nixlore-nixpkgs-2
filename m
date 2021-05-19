From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmw: ffmpeg_3 -> ffmpeg
Date: Wed, 19 May 2021 09:55:29 +0000
Message-ID: <123607.c843943479@nixpkgs.nixlore.dev>
In-Reply-To: <123607@nixpkgs.nixlore.dev>
References: <123607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123607#issuecomment-843943479
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tes3 was fixed up as well while at it. The launcher scripts are done separately now to avoid having to rebuild everything in case of changes to either lua or launcher scripts.
