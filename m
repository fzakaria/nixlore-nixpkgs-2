From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudatoolkit_11_7: init at 11.7.0
Date: Fri, 05 Aug 2022 22:21:06 +0000
Message-ID: <179912.c1207032765@nixpkgs.nixlore.dev>
In-Reply-To: <179912@nixpkgs.nixlore.dev>
References: <179912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179912#issuecomment-1207032765
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm interesting... so we should be marking TensorRT as broken in that case? at least we can't break evaluation haha

long term solution of course is to package cuDNN 8.4...
