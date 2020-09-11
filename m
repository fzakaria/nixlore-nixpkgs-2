From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 246 -> 246.4
Date: Fri, 11 Sep 2020 19:54:46 +0000
Message-ID: <97658.c691284593@nixpkgs.nixlore.dev>
In-Reply-To: <97658@nixpkgs.nixlore.dev>
References: <97658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97658#issuecomment-691284593
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a data point about this PR: I've been running this today on my router and desktop. It did not wreck my world so far.

I'm always scared about validating such big changes. Especially provided the past data of us breaking things after bumping systemd.

We need to find a way to improve the test coverage here. I'm still not sure how.
