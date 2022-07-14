From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsbackup: unstable-2020-09-30 -> unstable-2021-05-26
Date: Thu, 14 Jul 2022 19:30:10 +0000
Message-ID: <177207.c1184819084@nixpkgs.nixlore.dev>
In-Reply-To: <177207@nixpkgs.nixlore.dev>
References: <177207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177207#issuecomment-1184819084
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restricting `platforms` to `linux` breaks the darwin builds. Is there a reason not to build on darwin?
