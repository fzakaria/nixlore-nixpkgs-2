From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document unwritten rule of backporting to stable
Date: Fri, 02 Apr 2021 02:00:08 +0000
Message-ID: <118222.c812274652@nixpkgs.nixlore.dev>
In-Reply-To: <118222@nixpkgs.nixlore.dev>
References: <118222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118222#issuecomment-812274652
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generally this is captured by a comment saying something to the effect of:
```
#this needs to match upstream at all time, please backport
```

However, I don't think it hurts either
