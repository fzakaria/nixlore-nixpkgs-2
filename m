From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsjail: run newuidmap/newgidmap from PATH
Date: Tue, 19 Sep 2023 04:29:52 +0000
Message-ID: <255988.c1724815281@nixpkgs.nixlore.dev>
In-Reply-To: <255988@nixpkgs.nixlore.dev>
References: <255988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255988#issuecomment-1724815281
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the PATH version allows to specify «root can use uidmaps but non-root cannot», as it works now.
