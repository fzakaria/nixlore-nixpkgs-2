From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kn: 0.26.0 -> 0.27.0
Date: Sun, 14 Nov 2021 08:20:05 +0000
Message-ID: <145833.c968245489@nixpkgs.nixlore.dev>
In-Reply-To: <145833@nixpkgs.nixlore.dev>
References: <145833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145833#issuecomment-968245489
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just wondered why [`knative-v1.0.0`](https://github.com/knative/client/releases/tag/knative-v1.0.0) is tagged at the same time, referring the same commit as [`v0.27.0`](https://github.com/knative/client/releases/tag/v0.27.0)...
> 
> But `kn version` tells me it is v0.27.0, so I guess it should be fine? Not familiar with this package.

My bad, I missed https://knative.dev/blog/articles/knative-1.0/ so I guess some releases were renamed to announce the milestone.

Since both versions point to the same commit I will not change it for now, I will wait  for the next release.

Thanks for pointing out :)
