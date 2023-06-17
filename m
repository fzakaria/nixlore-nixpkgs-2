From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `element-desktop`: config.json is ignored
Date: Sat, 17 Jun 2023 19:39:42 +0000
Message-ID: <222924.c1595843897@nixpkgs.nixlore.dev>
In-Reply-To: <222924@nixpkgs.nixlore.dev>
References: <222924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222924#issuecomment-1595843897
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oof... so https://github.com/vector-im/element-web/blob/develop/docs/config.md documents the options of element-web, and element-desktop accesses the element-web configs (in the stated paths) on my NixOS install... does the element-desktop config.json deviation you suspect also have associated documentation?
