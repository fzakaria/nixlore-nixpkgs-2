From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird cannot install any extension
Date: Tue, 17 Aug 2021 18:57:43 +0000
Message-ID: <134433.c900552942@nixpkgs.nixlore.dev>
In-Reply-To: <134433@nixpkgs.nixlore.dev>
References: <134433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134433#issuecomment-900552942
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find any obvious explanation for this, since both Firefox 91 and Thunderbird 78 using the same build expression can install add-ons fine.
As a workaround you can use thunderbird-78, which is still present on nixos-unstable and seems to work fine.
