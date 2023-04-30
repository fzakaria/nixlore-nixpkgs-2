From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Sun, 30 Apr 2023 13:00:24 +0000
Message-ID: <223593.c1529020616@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1529020616
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it using a plugin downloaded the normal way? `ls ~/.cache/JetBrains/CLion*/plugins/` should give `brokenPlugins.json  brokenPlugins.json.etag  pluginsXMLIds.json  pluginsXMLIds.json.etag` (or at least it does on my system, where clion+copilot works)
