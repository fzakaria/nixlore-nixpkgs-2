From: "gmemstr" <gmemstr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/n8n: correct configuration, webhookUrl type
Date: Fri, 07 Jul 2023 07:53:08 +0000
Message-ID: <241783.c1624942562@nixpkgs.nixlore.dev>
In-Reply-To: <241783@nixpkgs.nixlore.dev>
References: <241783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241783#issuecomment-1624942562
X-GitHub-Login: gmemstr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Janik-Haag How would you recommend testing for something like this? I've gone through a few of the existing test files but I'm unsure how to test that the environment variable is correctly set in the systemd unit.
