From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baserow: unbreak the backend
Date: Thu, 01 Sep 2022 21:23:06 +0000
Message-ID: <188872.c1234797980@nixpkgs.nixlore.dev>
In-Reply-To: <188872@nixpkgs.nixlore.dev>
References: <188872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188872#issuecomment-1234797980
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes I have just packaged baserow backend as this was already quite some work for me as a NixOS beginner. I'm looking forward to package the frontend and a module as well. In the meantime it would be good to fix this package

In that case, I let you review this PR and merge it if it's fine, but it would be nice to have the frontend & module before the next NixOS release as it looks like to me a half-package IMHO, at least, it should be renamed to `baserow-api` or `baserow-server`.
