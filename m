From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [21.05] linux_5_13: init at 5.13
Date: Fri, 02 Jul 2021 20:04:39 +0000
Message-ID: <128533.c873231223@nixpkgs.nixlore.dev>
In-Reply-To: <128533@nixpkgs.nixlore.dev>
References: <128533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128533#issuecomment-873231223
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have removed the `_latest`, bump. Stable users using `_latest` should probably expect it to not break their dependent modules when upgrade kernel version
