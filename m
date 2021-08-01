From: "yisraeldov" <yisraeldov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shutter fails to build.
Date: Sun, 01 Aug 2021 19:43:18 +0000
Message-ID: <132324.c890575335@nixpkgs.nixlore.dev>
In-Reply-To: <132324@nixpkgs.nixlore.dev>
References: <132324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132324#issuecomment-890575335
X-GitHub-Login: yisraeldov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be nice but I think the problem is due to changes in perl packages

*From: *Bjørn Forsman ***@***.***>
*To: *NixOS/nixpkgs ***@***.***>
*CC: *Yisrael Dov Lebow ***@***.***>; Author ***@***.***>
*Received: *Aug 1, 2021 20:58:43
*Subject: *Re: [NixOS/nixpkgs] Shutter fails to build. (#132324)

> 'shutter' is outdated in nixpkgs, perhaps we should start with a package update.
> 
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/issues/132324#issuecomment-890562095], or unsubscribe[https://github.com/notifications/unsubscribe-auth/AABBX22PS4NG2JKLRJUGEG3T2WDNHANCNFSM5BLH2B7Q].
>  [data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAADAAAAAwCAYAAABXAvmHAAAABHNCSVQICAgIfAhkiAAABH9JREFUaIHtWU1u20YU/p4oFdGqRpbdWN5kW+YEpjeFpUoIcwK7BwhsFzmAD9DGdi5g6QSRYVUsshF1glLLrPyzLVCkKxeRxK8LyrY4w6FGP3YK1B8gQBy+/5l58+YReMLXhTyUYAYNphRVzx9EV+EhhD4mnhz42ljZumSwXQGcTbDgQugC4ikUISgRJI6AcV+qv1+uQu/SDjD4cQcUHyL+fIxsQ9iW6m+tZfQv7ACDugfiCCLuMgaAjCA4kGonXIR9IQfYbRxBsL8Ir1kojqV2fjAv21wOsOev4Z/RB31931EMQDYhEsGJP8sP3QgA+LHmYlxYA+AB8AH53sAf4lnxtWy1P6/cAfb8NdyMeoYl0wKGh7YbM9nwpUMAO/pLRigXt2ydsHcgqPe0yJNXEOwuun4n+6gJkXXlTSjVzpaNDKtzgN36sW48+igX3UWNBwCpdkKUiy6IvvLGS3RayJhFwKDuAdJLD6IvtXPP2lILsNsIIdhURrdmBWj2DBBH6WdeoezMl/NtUHZ8kFe5ujOQOwMMGrsATpXR3Kgw2K6ApT2A3t2GJyNAQsjwJG+jG2b7tdTO2yaeWTOgRrqVa3y3fgyULiDYT2UrETc5N0oX7DaMUZ3ITp/Mgt08A40zMEl1F+nR4YYpggzqkTm/q8SMpNZ5uQq9OTNQ8hTRA6PxSZayMx4ARFxTlkl0cJBvyz3MDpCu8tzMJAu2KxDZU2ivwfgtyJ3kF78FeZ22VPaSaGciveZVW6aQMwPKiSsSZZKxmK6JyGsID+AUPsGRv5Jf4ROEB5oTKu89wlxbplC8k6XcYTU4cfbRLvDSA3yPQuGLRlcofME4fg/IL1Ojmxrdra6xM61j03THtr6R3RZmGW/Sa19wkU0HAPJn+jE7smZdOh73SikyXLVIawf4sWZYh0rGIDbMQuLvcnln6tJxtwfUvo1WmyT1fIY2hBBMLSN5gzj+WdsHcfwNIG803iyounJqr5wZYHodmlKZjNL5XGQdlHeI+QJjPseYzxHzBSjvtLJZ5b2HYiyNe8LsgJY2Rb98YHLwkCcK7zogv0KkBZHW5H/aeNJcFxGv8m2xcQDDUBHimg4eqXX2Tes5GxwkPBlvkoNRmW3FlikYHZhE5yw9Wjo003dcbSYyLeSJVDvmTcqiWuyd5VWws7KQWsbuJCVvNpKoDjcSR6ZnhINkbLhhijwwKafV/hLRzDPQ5kamVpmXeOa8nKdzYIOk4zH+A0DlfnD2zc/mHFAjVklaKyvGzaiHaeMBQHg4i82qK8Fu/VirOBfo4WTKNrVryJO85XYL+7ZK5qUblwB/WqqtAjmFGvk5mgb2tVDZ8TNSZQWQHoPGaU5tr4HBdoXd+ofJ/Vfh42CepsH8rcWbcTtjJiYEjCBogxKiOP471VocOd9C6IHwjQ1hoo+y4z9IazGlJ3NPLAnLNa9iufY6MN9dOFvSAMD+o7bXU+q7DX/S+ng1i1bBGYhmXs/HBiv+xFTykqpVXG2fEH2AUVKYDcP/zCcmE56+E1viyYEn/N/xL1rLBlHOzMGSAAAAAElFTkSuQmCC###24x24:true###][Tracking image][https://github.com/notifications/beacon/AABBX2ZCL7FKZWYMWNORCLDT2WDNHA5CNFSM5BLH2B72YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOGUKOMLY.gif]
>
