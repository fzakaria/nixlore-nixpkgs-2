From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.qiskit-aer fails if you have too many cores
Date: Thu, 12 Nov 2020 23:32:31 +0000
Message-ID: <95527.c726405422@nixpkgs.nixlore.dev>
In-Reply-To: <95527@nixpkgs.nixlore.dev>
References: <95527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95527#issuecomment-726405422
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing because the cross-posted issue https://github.com/Qiskit/qiskit-aer/issues/892 was resolved, and I haven't heard any other complaints from @jonringer that this is failing to build when that patch is incorporated. The real test is PR #100007, which has that patch.
See also #102724.
