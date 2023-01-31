From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Bug_compiling_using_Agda_when_Unicode_=E2=9F=A8=E2=9F=A9_is?= =?utf-8?q?_in_file_system?=
Date: Tue, 31 Jan 2023 23:37:26 +0000
Message-ID: <172752.c1411220208@nixpkgs.nixlore.dev>
In-Reply-To: <172752@nixpkgs.nixlore.dev>
References: <172752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172752#issuecomment-1411220208
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps it should be default for agda, would there be any downside to this? 

I agree and will prepare a pull request. This comes up when updating to Agda 2.6.3, the stdlib doesn't compile without it.
