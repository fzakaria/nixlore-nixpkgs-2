From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] master_me: init at 1.2.0
Date: Sun, 16 Apr 2023 13:02:09 +0000
Message-ID: <226373.c1510375899@nixpkgs.nixlore.dev>
In-Reply-To: <226373@nixpkgs.nixlore.dev>
References: <226373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226373#issuecomment-1510375899
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a failing test https://github.com/NixOS/nixpkgs/pull/226373/checks?check_run_id=12776391277 caused by a too old macos version https://developer.apple.com/documentation/appkit/nspasteboardtypeowner
Is that correct?
Any suggestions?
