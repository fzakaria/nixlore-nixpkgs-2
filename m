From: "AnatolyPopov" <AnatolyPopov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-toolbox: init at 1.27.2.13801
Date: Sat, 21 Jan 2023 23:11:08 +0000
Message-ID: <206288.c1399351198@nixpkgs.nixlore.dev>
In-Reply-To: <206288@nixpkgs.nixlore.dev>
References: <206288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206288#issuecomment-1399351198
X-GitHub-Login: AnatolyPopov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Trying to login Toolbox always fails. It gets stuck at `Waiting for login in the default browser`. I tried with both brave and firefox set as default browser. It is unable to open browser.

This is a known thing and so far I don't know how to fix this. As a workaround, you can press the "Troubleshoot" button and it will allow you to log in with an authorization token.
