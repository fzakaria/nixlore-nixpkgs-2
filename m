From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: package v7.0
Date: Wed, 17 Aug 2022 15:29:10 +0000
Message-ID: <169371.c1218166121@nixpkgs.nixlore.dev>
In-Reply-To: <169371@nixpkgs.nixlore.dev>
References: <169371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169371#issuecomment-1218166121
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks fine. Hovewer, what is nixpkgs policy for having pre-release packages? Shouldn't we wait until 7.0 is officially released before adding it? Or is there a way to mark the package as pre-release?

I dont think there is an explicit policy for it. In my opinion its not an issue to add pre-release packages as long as the `version` attribute communicates its a preview release.
