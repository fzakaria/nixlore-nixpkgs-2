From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: init at 4.0.2
Date: Thu, 21 Jan 2021 20:39:38 +0000
Message-ID: <107405.c764922817@nixpkgs.nixlore.dev>
In-Reply-To: <107405@nixpkgs.nixlore.dev>
References: <107405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107405#issuecomment-764922817
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main burden is that we need to evaluate how does the GStreamer and GL support work – that is, does it crash without a wrapper.
