From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamtinkerlaunch: init at 11.11
Date: Tue, 08 Nov 2022 12:45:01 +0000
Message-ID: <200157.c1307159510@nixpkgs.nixlore.dev>
In-Reply-To: <200157@nixpkgs.nixlore.dev>
References: <200157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200157#issuecomment-1307159510
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this also suffers from the `.xxx-wrapped` as arg0 bug, let me know what the canonical resolution to that is:
```
Tue 08 Nov 2022 12:42:17 UTC INFO - main - No arguments provided. See '.steamtinkerlaunch-wrapped --help' for possible command line parameters
```
