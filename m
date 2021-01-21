From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor gccForLibs so gcc isn't inadvertently compiled
Date: Thu, 21 Jan 2021 00:49:33 +0000
Message-ID: <100686.c764109325@nixpkgs.nixlore.dev>
In-Reply-To: <100686@nixpkgs.nixlore.dev>
References: <100686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100686#issuecomment-764109325
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's land https://github.com/NixOS/nixpkgs/pull/110251, and then revisit this. I think the way the conditions are written can be improved, but after I broke things on the last attempt, I want to do this in multiple steps.
