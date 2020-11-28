From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SPAdes: add python dependency
Date: Sat, 28 Nov 2020 06:40:51 +0000
Message-ID: <89778.c735047252@nixpkgs.nixlore.dev>
In-Reply-To: <89778@nixpkgs.nixlore.dev>
References: <89778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89778#issuecomment-735047252
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem was in execution not build, python is a runtime dependency.
