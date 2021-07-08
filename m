From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update luajit
Date: Thu, 08 Jul 2021 06:41:09 +0000
Message-ID: <129542.c876173637@nixpkgs.nixlore.dev>
In-Reply-To: <129542@nixpkgs.nixlore.dev>
References: <129542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129542#issuecomment-876173637
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

*luajit_2_0*
https://github.com/LuaJIT/LuaJIT/compare/c2cfa04231785116d9d198462830f41ef94147c0...98f95f69180d48ce49289d6428b46a9ccdd67a46

Nothing dangerous :)

*luajit_2_1*
https://github.com/LuaJIT/LuaJIT/compare/839fb5bd72341d8e67b6cfc2053e2acffdb75567...e957737650e060d5bf1c2909b741cc3dffe073ac

String buffer gained new features: https://htmlpreview.github.io/?https://github.com/LuaJIT/LuaJIT/blob/v2.1/doc/ext_buffer.html
and some bug fixes.
