From: "malbarbo" <malbarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk: broken on i686
Date: Tue, 03 May 2022 23:36:33 +0000
Message-ID: <153528.c1116761782@nixpkgs.nixlore.dev>
In-Reply-To: <153528@nixpkgs.nixlore.dev>
References: <153528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153528#issuecomment-1116761782
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried different configurations and was able to complete the building without any memory issue by setting separateDebugInfo to false.
