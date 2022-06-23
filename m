From: "sandikata" <sandikata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: openGL does not work with Nvidia GPUs
Date: Thu, 23 Jun 2022 06:06:40 +0000
Message-ID: <164436.c1163989127@nixpkgs.nixlore.dev>
In-Reply-To: <164436@nixpkgs.nixlore.dev>
References: <164436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164436#issuecomment-1163989127
X-GitHub-Login: sandikata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try it, but Nvidia do not support it at all. Virtio works over mesa (i've read some persons were succeeded with nvidia + virtio-gpu) but no one of their solutions works at all. Cannot say if they're fake or not.
