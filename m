From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxStable: add patch for CVE-2021-3618
Date: Sun, 17 Apr 2022 13:23:19 +0000
Message-ID: <168941.c1100874720@nixpkgs.nixlore.dev>
In-Reply-To: <168941@nixpkgs.nixlore.dev>
References: <168941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168941#issuecomment-1100874720
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems safe enough for a client that follows the protocol perfectly, and IMAP-only… I guess we could merge it unless someone using Nginx for mail appears and explains what's wrong?
