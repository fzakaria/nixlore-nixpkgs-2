From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.mpris: fix build
Date: Sat, 17 Oct 2020 07:44:20 +0000
Message-ID: <100779.c710768186@nixpkgs.nixlore.dev>
In-Reply-To: <100779@nixpkgs.nixlore.dev>
References: <100779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100779#issuecomment-710768186
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix! Could please only change the commit message to:

```
mpvScripts.mpris: Use mpv-unwrapped

Needed after #88620 to fix evaluation in some cases. Fixes #100771
```
