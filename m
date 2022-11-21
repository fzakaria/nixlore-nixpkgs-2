From: "ck3mp3r" <ck3mp3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Adding ability to set image architecture when creating OCI images using DockerTools
Date: Mon, 21 Nov 2022 10:27:10 +0000
Message-ID: <201902.c1321832822@nixpkgs.nixlore.dev>
In-Reply-To: <201902@nixpkgs.nixlore.dev>
References: <201902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201902#issuecomment-1321832822
X-GitHub-Login: ck3mp3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth is there anything else you need me to do on this? I'm advocating the use of nixpkgs for a large project (sadly cannot elaborate more on this, Fintech related, thus requiring deterministic builds) and it kinda rests on us having these changes made... also, we are going to look into authentication during pullImage calls as it currently doesn't seem to support pulling images from private repositories.
