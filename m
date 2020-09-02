From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numworks: init udev rules and module
Date: Wed, 02 Sep 2020 16:08:25 +0000
Message-ID: <96831.c685837860@nixpkgs.nixlore.dev>
In-Reply-To: <96831@nixpkgs.nixlore.dev>
References: <96831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96831#issuecomment-685837860
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`50-numworks-calculator.rules` is missing, maybe you could also change the commit message to:

```
numworks-udev-rules: init udev rules and module
```

(Since the first part should be the attribute name.)
