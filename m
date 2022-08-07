From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjwt-typed: unbreak with minor changes
Date: Sun, 07 Aug 2022 10:56:08 +0000
Message-ID: <185477.c1207381335@nixpkgs.nixlore.dev>
In-Reply-To: <185477@nixpkgs.nixlore.dev>
References: <185477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185477#issuecomment-1207381335
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nearly there. Can you put the link into a comment above the line with the override? I personally also like to add a timestamp

```
# 2022-08-07: Bounds are to restrictive: https://github.com/marcin-rzeznicki/libjwt-typed/issues/2
```

and then please rebase everything into one commit.
