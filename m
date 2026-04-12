From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix ssh kerberos by removing duplicate ::1 line in /etc/hosts
Date: Sun, 12 Apr 2026 09:09:57 +0000
Message-ID: <129270.c4231181423@nixpkgs.nixlore.dev>
In-Reply-To: <129270@nixpkgs.nixlore.dev>
References: <129270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129270#issuecomment-4231181423
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`::1` is no longer in `/etc/hosts` nowadays.
