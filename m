From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unvanquished: 0.53.2 -> 0.54.0
Date: Mon, 30 Jan 2023 23:58:26 +0000
Message-ID: <213574.c1409539230@nixpkgs.nixlore.dev>
In-Reply-To: <213574@nixpkgs.nixlore.dev>
References: <213574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213574#issuecomment-1409539230
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It opened a window and stayed stuck for 5mn on black screen, then I closed the process. Might try later.
```
--- Common Initialization Complete --- 
Calling GetRefAPI… 
SDL_Init( SDL_INIT_VIDEO )...  
Using SDL version 2.24.2 
SDL using driver "x11" 
Initializing OpenGL display 
Using GLEW version 2.2.0 
Display aspect: 1.778 
Display resolution: 2560x1440 
...setting mode -2: 2560×1440 
Using preferred context - 24-bit OpenGL 3.2 core 
OpenGL Renderer: NVIDIA GeForce RTX 3060/PCIe/SSE2 
Using GL3 Renderer in OpenGL 3.x mode... 
Available modes: '1280x720 1920x1080 2048x1152 2560x1440 1440x900 1680x1050 1920x1200 720x480 640x480 800x600 1024x768 1920x1440 1280x1024 2560x1080 1440x480 ' 
Detected graphics driver class 'OpenGL 3+' 
Detected graphics hardware class 'generic' 
Initializing OpenGL extensions 
...ignoring GL_ARB_debug_output 
...found shading language version 150 
...using GL_ARB_half_float_pixel 
...using GL_ARB_texture_float 
...using GL_EXT_gpu_shader4 
...using GL_EXT_texture_integer 
...using GL_ARB_texture_rg 
...using GL_ARB_texture_gather 
...using GL_EXT_texture_compression_s3tc 
...using GL_ARB_texture_compression_rgtc 
...using GL_EXT_texture_filter_anisotropic 
...using GL_ARB_half_float_vertex 
...using GL_ARB_framebuffer_object 
...using GL_ARB_get_program_binary 
...using GL_ARB_buffer_storage 
...using GL_ARB_uniform_buffer_object 
...using GL_ARB_map_buffer_range 
...using GL_ARB_sync 
GL_VENDOR: NVIDIA Corporation 
GL_RENDERER: NVIDIA GeForce RTX 3060/PCIe/SSE2 
GL_VERSION: 3.2.0 NVIDIA 525.85.05 
GL_MAX_TEXTURE_SIZE: 32768 
GL_SHADING_LANGUAGE_VERSION: 1.50 NVIDIA via Cg compiler 
GL_MAX_VERTEX_UNIFORM_COMPONENTS 4096 
GL_MAX_VERTEX_ATTRIBS 16 
Occlusion query bits: 32 
GL_MAX_DRAW_BUFFERS: 8 
GL_TEXTURE_MAX_ANISOTROPY_EXT: 16.000000 
GL_MAX_RENDERBUFFER_SIZE: 32768 
GL_MAX_COLOR_ATTACHMENTS: 8 
PIXELFORMAT: color(24-bits) 
MODE: -2, 2560 x 1440 fullscreen hz: N/A 
Using OpenGL version 3.2, requested: 3.2 
Using OpenGL 3.x context. 
Using an OpenGL core profile. 
OpenGL 3.x context is not forward compatible. 
Using OpenGL extensions: GL_ARB_half_float_pixel GL_ARB_texture_float GL_EXT_gpu_shader4 GL_EXT_texture_integer GL_ARB_texture_rg GL_ARB_texture_gather GL_EXT_texture_compression_s3tc GL_ARB_texture_compression_rgtc GL_EXT_texture_filter_anisotropic GL_ARB_half_float_vertex GL_ARB_framebuffer_object GL_ARB_get_program_binary GL_ARB_buffer_storage GL_ARB_uniform_buffer_object GL_ARB_map_buffer_range GL_ARB_sync 
Using S3TC (DXTC) texture compression. 
Using GPU vertex skinning with max 233 bones in a single pass, models are hardware accelerated. 
```
