From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cudatext:_1.142.0_=E2=86=92_1.143.0?=
Date: Tue, 14 Sep 2021 12:53:29 +0000
Message-ID: <136912.c919121005@nixpkgs.nixlore.dev>
In-Reply-To: <136912@nixpkgs.nixlore.dev>
References: <136912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136912#issuecomment-919121005
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Strange that Github has changed 'look' of checksums:
> 
> ```
>     "rev": "v11.3.1",
>     "sha256": "1f95rdpfwqy9fipzybi17nbhq46zj45yjps21p2hplhinrr49n2p"
> ```
> 
> to
> 
> ```
>     "rev": "v11.4",
>     "sha256": "sha256-jZL8lzjua033E76IL0HIk/fihC73ifCb4LqMni7vvb0="
>   }
> ```

That's OK, nixFlake generates SRI hash.
