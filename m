From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenith: re-enable aarch64
Date: Fri, 22 May 2020 18:20:54 +0000
Message-ID: <88616.c632838890@nixpkgs.nixlore.dev>
In-Reply-To: <88616@nixpkgs.nixlore.dev>
References: <88616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88616#issuecomment-632838890
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, you need to put in _this_ PR only the commit:

```
zenith: re-enable aarch64
```

And if this doesn't work yet, put a `[WIP]` prefix to the PR title.
