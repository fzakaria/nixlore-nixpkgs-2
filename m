From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fq: 0.7.0 -> 0.8.0
Date: Fri, 06 Oct 2023 04:12:02 +0000
Message-ID: <259298.r1661085004@nixpkgs.nixlore.dev>
In-Reply-To: <259298@nixpkgs.nixlore.dev>
References: <259298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259298#pullrequestreview-1661085004
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
fq . ~/2023-10-06_06-11.png 
      |00 01 02 03 04 05 06 07 08 09 0a 0b 0c 0d 0e 0f 10 11|0123456789abcdef01|.{}: /home/ces/2023-10-06_06-11.png (png)
0x0000|89 50 4e 47 0d 0a 1a 0a                              |.PNG....          |  signature: raw bits (valid)
0x0000|                        00 00 00 0d 49 48 44 52 00 00|        ....IHDR..|  chunks[0:7]:
0x0012|01 96 00 00 00 9f 08 02 00 00 00 55 e2 68 bd 00 00 00|...........U.h....|
*     |until 0x7c35.7 (end) (31790)                         |                  |
```

(this is awesome)

Reviewed-by: cafkafk <cafkafk@users.noreply.github.com>
