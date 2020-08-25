From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: use buildFHSUserEnv to avoid crashing
Date: Tue, 25 Aug 2020 15:50:16 +0000
Message-ID: <96246.c680109968@nixpkgs.nixlore.dev>
In-Reply-To: <96246@nixpkgs.nixlore.dev>
References: <96246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96246#issuecomment-680109968
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JJJollyjim yes, but allowing for the initial `/usr/bin/wget` to succeed makes the failure with libappindicator irrelevant.
