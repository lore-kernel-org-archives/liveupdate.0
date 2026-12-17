Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536316;
	b=U4IwixjG+GurEsr6SCiLVHA30lLH/fgMZk/4eyhfYhc0t7Rt98shKUfWhne80TpJWdRG
	 SY+nCtnhrgvTZsCa4eGYZvvrf2Aeume9zCh6LG0hJCxjE0BE0Nff7x0O3eLkAPbaxXSSW
	 +BwHz8YKb0s2BLdMmdFh7fR4a7rkLLke1q6TKjGne8u2HvF18UVZ2IkjMW+p51AU2Gc5O
	 SGBtoisqQe2eCh9LWCMTmewnQQBHrCX1bMQQB8nIByIauwkRLLzeoueW1M6AaIUyHNt9x
	 HjQ+9hLfpN2Ajr2T+UVx+9HGwIVfwuRsaQX5UTjQkz6P3dLsEAwPrnvJYF2yBqo1l2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=cJ3/bNrWmSqLNODLjFAgPvNFtRycVk8TyxJkf3z/43k=;
	b=4cd4eDCrvQaSFodlQcAHlUXPon0qBUqXOeLFYUkHkreigbBpTZfDb9wbVizN8x8AiqKU
	 p/4z6RuFCerms2XN3MPgf0++3frReRPHR8cMCuyJPDWbbSQEOBf3hw3dytPep9OSis/ct
	 5byk9RDdSEo6MYgT16nnNOmrg+2a96yynwDEfjvgJHnYCSiFNfC2wTl0jQDQo09og7Q2g
	 Q5DhTmq5wJqYnIN4iBduM0vNNZ5Jd0uYp+JaMmmw1ljy4J5VWy04Kscl/4z8PbZJzvLeE
	 PfE6seR62VwE9/2/ottbHCKK9r90GQgbNkFo8vAaV9D3vKJ+mdewVUVCQOroEaWiAUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L7YOnTmY;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACF9606A338
	for <liveupdate@lists.linux.dev>; Thu, 17 Dec 2026 19:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BACF9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L7YOnTmY
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f146d5607aso19245ad.0
        for <liveupdate@lists.linux.dev>; Thu, 17 Dec 2026 11:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797536315; x=1798141115; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cJ3/bNrWmSqLNODLjFAgPvNFtRycVk8TyxJkf3z/43k=;
        b=L7YOnTmY3Xykm0V4BI/CUsXjlQ8h7R3z608A0yhU5jN7QXaO3AkHhHsYOlJ9ZB5t4T
         1uGyqbwREAeooe+o4pKo/pFFfXHwNRL6y/QyhD3lKnaMZ+1Wtn9l9vwyMIyI5wFowhmW
         zKbcdVHi8pm6yEon9h2GEQ45i90EhU4yhwUzHVA/t9k+7Rs/ilXc0ZuLrSgKjAP8A7HL
         XR8p5vq99BgNnq/sdqR2oCCfzpmYgt+NyzcgDpN5MZfyrZg3hlPe61kZndo37Wq94Xgt
         PtZXSAX27y+34vrRRpdW2x15kRhcRDODVDDgeOjOUCLMOFUj6BYuwcLMKhNdaHXq9zGl
         LJ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536315; x=1798141115;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cJ3/bNrWmSqLNODLjFAgPvNFtRycVk8TyxJkf3z/43k=;
        b=RMIVBf4W1zhUJmJM9z2dvEcTl51z1wlnbtitlCNaYJOWo0fKjwODMEdBQyfwE8SeNU
         TncwSHGG/XiXNKp0Xv0vWNyerPtJo+9tE2UEZJZMN0FzPpptiCCfEbmf0+MhvpFddHkN
         Dmian3iesieSXcbuEjrr7KIBmJm/woMM3Cv71BTczOitf/MWNnv9AEL98I2xuH9Z8CII
         a8455SpN/EcUZRoKnXegsRS71oKuFZM78REoO7s1uld6fInhxwucYDkVNei6Su5I117V
         0YiknsBU73sicMovaieR0HO7ngioXaq5rkvH4c36e8K/iluyKF4KD5TiPOpRM0ODrJuW
         v2+A==
X-Forwarded-Encrypted: i=1; AL+hErFtXuPvmYToCFLriJ1shh+NXQ56RoIog7MDYlOdcEh/bTzzY3xRO4Mqc50K/YZznMb8oBX50U8kGDt2@lists.linux.dev
X-Gm-Message-State: AB4q+uEAH9jm6kBJ8++f0mPyCw68YtnU+VPwHgytaHAOza3f3tgQhD4A
	+GfIBUviNuZCpOHbPatRasDm0P9x4kZlu0D+IVk7paaw7Aybs/CN2hI3cBst903Eng==
X-Gm-Gg: AZFdTZc8zJ3JzEgBWNbF/nyDNLpHi6mvgg0qlicsK/Gwlfk7PXWcvO3GtFAAhwRFNZk
	eQ1zpIfUZuPW9pBbpOoBOJyQxnfi6cnFwaKPOgu51eY3IN8MaKfpzjecu7TXayLt8wJd94xEfXA
	qwhBK5ConpAJv3Ejf2sg17OhM9OSvi/kGnJmve+JFprdpVMC38L40i/TuVFQQ2Nzzi56cWbeNbX
	WXANvzyQbY1YPh9p0Jn157ezf1hXEBZkzl2q/jobRDQ+gRb8KiGMHe2m0iPFSD1mj/ZjHetWoOa
	9IpAIcGugrBSm+H2nsDr0/2Rs5Klp/LEgv00pR5Hm4xLUkiho+vtC1nTfUuhZh3IW097GLKLrB3
	CHPkZNVMeDW7/kqdWEnH9torVD1D/sqISyVs6UvqeFOinErcPIT4hg2nIc215TkyjIekO9QNuqO
	Wz23grjlQtOi6XMAsZqemyOSZtzd++UnN7Bv0PBXaIvTylSAauJE9747aXNHa+o9grt2N8jrxlz
	YK7G4y7tlr5U/ktQEo8nTQ6FVAKFrIrJogyZ1tqaHNVC3ZdgbHtKOCA30Pxa+J3PGv63UTs0j6Z
	/gvlIF1C9ZRGyORZGhfmEICsJRili8/5tLPenCaCbxnldL9UiFbVfW1d09v0kCYtclL+aIU+S6I
	UW0sm1DjOzB5b
X-Received: by 2002:a17:903:2281:b0:2e6:d25:d874 with SMTP id d9443c01a7336-2f568b62de5mr280985ad.10.1797536314335;
        Thu, 17 Dec 2026 11:38:34 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm9173964b3a.22.2026.12.17.11.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:38:33 -0800 (PST)
Date: Thu, 17 Dec 2026 19:38:25 +0000
From: Pranjal Shrivastava <praan@google.com>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jordan Richards <jordanrichards@google.com>,
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>,
	Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 04/18] selftests/liveupdate: Support building the
 kexec tests against nolibc
Message-ID: <ayQ6Mf7kDU0aYPCF@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-5-dmatlack@google.com>
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214182938.3188494-5-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:23PM +0000, David Matlack wrote:
> Add a NOLIBC=1 mode to the liveupdate selftests Makefile, which builds
> the tests that run across kexec, and the init process that runs them in
> vmtest.sh's VMs, as static binaries against nolibc.
> 
> vmtest.sh builds these binaries with its own compiler invocations
> today, and this mode will let it use the Makefile instead. The
> liveupdate test is not built in this mode since it uses the kselftest
> harness, which requires libc. make clean removes the binaries of both
> modes.
> 
> Build with -fno-stack-protector in this mode, since nolibc does not set
> up the thread pointer that the stack protector reads its canary from.
> With compilers that enable the stack protector by default, e.g. on
> Ubuntu, the binaries would otherwise crash.
> 
> Fix two warnings in init.c that show up now that it is built with -Wall:
> an unused variable, and status possibly being used uninitialized if
> waitpid() fails.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  tools/testing/selftests/liveupdate/Makefile | 16 ++++++++++++++++
>  tools/testing/selftests/liveupdate/init.c   |  4 ++--
>  2 files changed, 18 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
> index 31517a07f531..98982cd236a4 100644
> --- a/tools/testing/selftests/liveupdate/Makefile
> +++ b/tools/testing/selftests/liveupdate/Makefile
> @@ -1,6 +1,13 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  
> +# With NOLIBC=1, build the tests that run across kexec, and the init process
> +# that runs them, as static binaries against nolibc. vmtest.sh uses this to
> +# build the initrds for its VMs.
> +ifeq ($(NOLIBC),)
>  TEST_GEN_PROGS += liveupdate
> +else
> +TEST_GEN_FILES += init
> +endif
>  
>  TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
>  TEST_GEN_PROGS_EXTENDED += luo_multi_session
> @@ -12,6 +19,12 @@ TEST_FILES += do_kexec.sh
>  include ../lib.mk
>  include lib/libliveupdate.mk
>  
> +ifneq ($(NOLIBC),)
> +CFLAGS += -static -nostdlib -nostdinc -I$(top_srcdir)/tools/include/nolibc
> +# nolibc does not set up the thread pointer that the stack protector
> +# reads its canary from.
> +CFLAGS += -fno-stack-protector
> +endif

With LLVM=1, building $(OUTPUT)/init fails to link because clang optimizes
fprintf(stderr, "INIT: ...\n") calls into external calls to fwrite(),
which nolibc defines as static:

  init.c:(.text+0x640): undefined reference to `fwrite'
  make: *** [../lib.mk:230: .../init] Error 1

Since patch 5 switches vmtest.sh from calling "$CROSS_COMPILE"gcc directly
to calling make, this breaks running vmtest.sh / run-vmtests.sh with
LLVM=1 in the environment.

IIUC, adding -ffreestanding to the NOLIBC CFLAGS (similar to 
tools/testing/selftests/vDSO/Makefile) fixes it on x86_64, arm64 &
riscv64, while keeping GCC builds clean.

With that fixed (and the init rule / init.d changes already planned for v3):

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
