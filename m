From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asleap: init at 06-20-2021
Date: Wed, 08 Jun 2022 07:30:46 +0000
Message-ID: <175969.c1149564095@nixpkgs.nixlore.dev>
In-Reply-To: <175969@nixpkgs.nixlore.dev>
References: <175969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175969#issuecomment-1149564095
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error:

```
error: undefined variable 'thehedgeh0g'

       at /home/fab/.cache/nixpkgs-review/pr-175969/nixpkgs/pkgs/tools/networking/asleap/default.nix:25:39:

           24|     license = licenses.gpl2Only;
           25|     maintainers = with maintainers; [ thehedgeh0g ];
             |                                       ^
           26|   };
```
