From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesurvey: mark as insecure
Date: Sat, 30 Jan 2021 09:57:19 +0000
Message-ID: <111218.c770186635@nixpkgs.nixlore.dev>
In-Reply-To: <111218@nixpkgs.nixlore.dev>
References: <111218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111218#issuecomment-770186635
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In general, i don't like when we remove packages. Someone has put work into it. We should always try to find a new maintainer first. I think there aren't formal rules for that yet.

By keeping around packages that are unmaintained, we set the the wrong expectations and expose unknowing users to known vulnerabilities (which is at least solved by marking the package insecure).
