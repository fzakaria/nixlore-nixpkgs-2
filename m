From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfireApplications,wayfirePlugins: recurseIntoAttrs
Date: Sun, 07 Feb 2021 23:31:58 +0000
Message-ID: <112345.c774788563@nixpkgs.nixlore.dev>
In-Reply-To: <112345@nixpkgs.nixlore.dev>
References: <112345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112345#issuecomment-774788563
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112345` at e3497fbc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- wayfireApplications-unwrapped.wcm

  2 packages built:

- wayfirePlugins.wayfire (wayfireApplications-unwrapped.wayfire)
- wayfirePlugins.wf-shell (wayfireApplications-unwrapped.wayfirePlugins.wf-shell)
