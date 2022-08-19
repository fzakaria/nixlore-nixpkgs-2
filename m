From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinnamon.cinnamon-common: fix various issues
Date: Fri, 19 Aug 2022 10:55:34 +0000
Message-ID: <187434.c1220536495@nixpkgs.nixlore.dev>
In-Reply-To: <187434@nixpkgs.nixlore.dev>
References: <187434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187434#issuecomment-1220536495
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this by editing a menu entry with the virtual keyboard:

Note: for menu editor, Non English user can still encounter some l10n issues like translated strings are not modified, we will track the issue in https://github.com/NixOS/nixpkgs/issues/121307 since likely that is the root cause

![2022-08-19 18-54-31屏幕截图](https://user-images.githubusercontent.com/20080233/185603824-f8e95a76-6f8d-4296-8327-b659d4a450be.png)
