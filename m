From: "benj9000" <benj9000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID sandbox helper breaks packages in Single User Installation
Date: Tue, 15 Apr 2025 21:53:13 +0000
Message-ID: <121694.c2807613133@nixpkgs.nixlore.dev>
In-Reply-To: <121694@nixpkgs.nixlore.dev>
References: <121694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121694#issuecomment-2807613133
X-GitHub-Login: benj9000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the behaviour for a multi-user installation on Ubuntu 24.04. I observed Chromium, Google Chrome, Slack, and Obsidian to not start. On 22.04 these application worked without issues.
