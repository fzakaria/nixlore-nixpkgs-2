From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: use __noChroot to avoid permission errors
Date: Sat, 29 Apr 2023 05:49:23 +0000
Message-ID: <228696.c1528666297@nixpkgs.nixlore.dev>
In-Reply-To: <228696@nixpkgs.nixlore.dev>
References: <228696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228696#issuecomment-1528666297
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the comments in https://github.com/NixOS/nixpkgs/pull/204278 it could be that @svanderburg is inactive. In that case @jakubgs are you happy to make the change to make the check happen at runtime? Do you think it makes sense?
