From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: assign ids to many headings
Date: Tue, 28 Mar 2023 15:22:02 +0000
Message-ID: <223442.c1487098069@nixpkgs.nixlore.dev>
In-Reply-To: <223442@nixpkgs.nixlore.dev>
References: <223442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223442#issuecomment-1487098069
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is nrd?
> 
> I suppose the end goal is to be strict about this in the Nixpkgs manual?

nrd is nixos-render-docs, which renders the nixos manual today. the goal is to use the same tooling (more strict) for nixos and nixpkgs manuals, yes :) there's a way to go yet, but making sure all headings have ids is the first step.
