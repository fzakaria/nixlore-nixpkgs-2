From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysimplegui: init at 4.55.1
Date: Thu, 30 Dec 2021 18:24:40 +0000
Message-ID: <152756.c1003136779@nixpkgs.nixlore.dev>
In-Reply-To: <152756@nixpkgs.nixlore.dev>
References: <152756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152756#issuecomment-1003136779
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

idk for real but upstream names the tk version as just PySimpleGUI

BTW found a thing to test the library

```python
import PySimpleGUI as sg
sg.main()
```

Very cool and useful
