From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] php: Multiple package and extension updates
Date: Fri, 25 Jun 2021 21:52:40 +0000
Message-ID: <128087.c868851831@nixpkgs.nixlore.dev>
In-Reply-To: <128087@nixpkgs.nixlore.dev>
References: <128087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128087#issuecomment-868851831
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3.4.4 -> 3.5.0
> 2.18.4 -> 3.0.0
> 4.6.1 -> 4.7.3

I've really got to question porting some of these bumps back to the "stable" release. What is the purpose of a stable release if it's going to receive random surprises? Why not just track `master` if people want to keep up with all these versions?
