From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Wed, 20 Apr 2022 02:51:12 +0000
Message-ID: <169296.c1103417169@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1103417169
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of now, we can:
- [x] build and run normal qt application
- [x] build and run qml application
- [x] use input methods in qt application

Are there any other usecases that I might have missed?
I'm not a fan of qmake, and adding support for it would be a huge burden.
