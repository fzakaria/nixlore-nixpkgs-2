From: "madetara" <madetara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passExtensions.pass-import not working due to breaking change in pykeepass
Date: Thu, 19 Nov 2020 15:33:20 +0000
Message-ID: <104088.c730453821@nixpkgs.nixlore.dev>
In-Reply-To: <104088@nixpkgs.nixlore.dev>
References: <104088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104088#issuecomment-730453821
X-GitHub-Login: madetara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have pykeepass installed the way you proposed. 
The problem is that pass-import is [broken](https://github.com/roddhjav/pass-import/issues/121) with `pykeepass` of version 3.2.1
