From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phosh-mobile-settings: init at 0.21.1
Date: Sat, 01 Oct 2022 10:44:28 +0000
Message-ID: <193845.c1264323318@nixpkgs.nixlore.dev>
In-Reply-To: <193845@nixpkgs.nixlore.dev>
References: <193845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193845#issuecomment-1264323318
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds for me but fails with 
```
(phosh-mobile-settings:54302): GLib-GIO-ERROR **: 13:42:33.026: Settings schema 'org.sigxcpu.feedbackd' is not installed
Trace/breakpoint trap (core dumped)
```
