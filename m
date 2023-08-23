From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pdf2docx init
Date: Wed, 23 Aug 2023 12:06:53 +0000
Message-ID: <250929.c1689843623@nixpkgs.nixlore.dev>
In-Reply-To: <250929@nixpkgs.nixlore.dev>
References: <250929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250929#issuecomment-1689843623
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After searching a bit on the internet, it looks like the icon format on linux should be xbm
https://stackoverflow.com/questions/11176638/tkinter-tclerror-error-reading-bitmap-file
(I looked at the error, and the path that is referenced, exists, it seems to be a problem of icon format on linux).
I need the library for paddle_ocr.
What would you rather have here ? 
I'm happy to open an issue upstream, but I don't think it will get a lot of attention.
I can add a comment that says to add a toPythonApplication link when the xbm icon has been contrbuted.
Let me know if you have a better idea.
