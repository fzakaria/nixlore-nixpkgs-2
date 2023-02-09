From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] awsebcli: fix up, requests and future dependencies
Date: Thu, 09 Feb 2023 09:02:31 +0000
Message-ID: <215468.c1423848339@nixpkgs.nixlore.dev>
In-Reply-To: <215468@nixpkgs.nixlore.dev>
References: <215468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215468#issuecomment-1423848339
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to suggest a different solution for stable.  I just noticed that the package wouldn't evaluate now and fixing just eval wouldn't suffice to make it build.
