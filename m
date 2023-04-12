From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Imgui: Code using Imgui fails to compile when using platform backend imports
Date: Wed, 12 Apr 2023 14:52:06 +0000
Message-ID: <225791.c1505417263@nixpkgs.nixlore.dev>
In-Reply-To: <225791@nixpkgs.nixlore.dev>
References: <225791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225791#issuecomment-1505417263
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @mjjs, you mentioned you were able to patch it. Can you please post it? Something to also consider is that a modification on the way this is built might not be possible because some packages are dependent of it, so the patch might be the proper (if not the only solution) to this. That's why I want to check it.
