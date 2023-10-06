From: "n-riesco" <n-riesco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: NixOS 23.05: Received signal 11 SEGV_ACCERR 7fe40a36a75a
Date: Fri, 06 Oct 2023 23:46:44 +0000
Message-ID: <259379.c1751506620@nixpkgs.nixlore.dev>
In-Reply-To: <259379@nixpkgs.nixlore.dev>
References: <259379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259379#issuecomment-1751506620
X-GitHub-Login: n-riesco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also set:

```
  system.autoUpgrade.enable = true;
  system.autoUpgrade.allowReboot = false;
```

Is there anything else I can provide?
