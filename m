From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: archive on Darwin embed date
Date: Thu, 06 Jul 2023 12:57:21 +0000
Message-ID: <240014.c1623635377@nixpkgs.nixlore.dev>
In-Reply-To: <240014@nixpkgs.nixlore.dev>
References: <240014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240014#issuecomment-1623635377
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see llvm-ar also zeros out uid and gid: https://github.com/llvm/llvm-project/blob/00c27397dc63358bc7e5975c7af80efbf863d2c2/llvm/tools/llvm-ar/llvm-ar.cpp#L70-L71.
