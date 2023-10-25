From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: indilib: ZWO and QHY cameras aren't recognised
Date: Wed, 25 Oct 2023 20:24:57 +0000
Message-ID: <176838.c1780000298@nixpkgs.nixlore.dev>
In-Reply-To: <176838@nixpkgs.nixlore.dev>
References: <176838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176838#issuecomment-1780000298
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The qhy sdk is shipped in indi-3rdparty and should work for indi. Unless you need the qhy sdk for something else, using indi-full should be sufficient.
