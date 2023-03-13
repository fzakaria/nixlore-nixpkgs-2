From: "elesiuta" <elesiuta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picosnitch: init at 0.12.0
Date: Mon, 13 Mar 2023 21:02:31 +0000
Message-ID: <220761.c1466952478@nixpkgs.nixlore.dev>
In-Reply-To: <220761@nixpkgs.nixlore.dev>
References: <220761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220761#issuecomment-1466952478
X-GitHub-Login: elesiuta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/220784 was fixed so the neutral tests should now pass. 

@ofborg build picosnitch picosnitch.passthru.tests
