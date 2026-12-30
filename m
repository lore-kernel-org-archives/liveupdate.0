Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622037;
	b=C1YRwbe+6KzsDiNhc+69qojsn/HMbmQrDhPaH/LWLs7YONP7GyRW+taDvfQTmBfq/YJc
	 cFz7aGfO/5s2xO1yO/Yt+0BX1GWLOnFLmAR4xUbZPdTlU63lypi+aIV+HGg5ST02TXeUY
	 q48XP3uMy3uqgkbLkoNCcEQ2QVdN0V8jSQ1SR0qOCVw3fiFD3f+bblQ/ItR9C78gsoL+N
	 dGn/WaGhZutByYRUlKCxJGRAA93ic/TvuHk72au9RBez84tBUcnLX5TfDf7oUzwuLU82B
	 y2brzISdMiJ5vhU+oXa6m65qwNfFTJ+a59nO/hkA+CHFoMQLNk2Xo3edElcYYMFk0jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622037;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=GNUgXSxoh9vhwcW8P83HDgHqUuIxxm7fZztmvPZQqAo=;
	b=FsP9neNshCG4FNxjgZWUqeKIEJbF4d//vKCVToptU6ujytioAZjOLFYH85BXR7LZKZcP
	 hAFjiiTeTGUcp5XAuMp3f/L10AdFFl4hBhTymtxuR3iBQzut17Z53r/B5bWOkrHKwAClj
	 f44t6DDFSHDqlTLnirUwbGcc3h8MJ4PqDiL6T4jfScK744O3svzCfyCF4RLcPaSE28svf
	 ALEA4foetwSpIsGj+kxj6d8GcOJblk3TT3t489Tq+0Qo7wredjEpxS9RJP1+KsVJD9I78
	 qgS5dUB/tHwFEy7WHD1QYfTvmop+Kn8Ly/qO1YawOvHOE0nyhtvt0n2XEoeT46m9qmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F9eL4pFj;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D7E606A684
	for <liveupdate@lists.linux.dev>; Wed, 30 Dec 2026 09:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2D7E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F9eL4pFj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622036;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GNUgXSxoh9vhwcW8P83HDgHqUuIxxm7fZztmvPZQqAo=;
	b=F9eL4pFjjJB4KYAbgtkDhHys9Y/bbeQgRKVSDYVv4nF+LtSmwO+gayhl2WpastHMYMKWsS
	d3wYBPtOGFLaClTePkazSM+jLC7Bx0rcrAmiQ60TEs/wKSY9mfLxXlx3BLC8ugpkIQ7pnY
	qRcmCRF7IE4FtpLRKsCqt/CtbqVctVY=
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-31-6PoGZJJDNHWmmalAB9N76A-1; Wed, 30 Dec 2026 09:13:53 +0000
X-MC-Unique: 6PoGZJJDNHWmmalAB9N76A-1
X-Mimecast-MFC-AGG-ID: 6PoGZJJDNHWmmalAB9N76A_1798622033
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2b36c3cfaso2679580b3a.3
        for <liveupdate@lists.linux.dev>; Wed, 30 Dec 2026 01:13:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622033; x=1799226833;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GNUgXSxoh9vhwcW8P83HDgHqUuIxxm7fZztmvPZQqAo=;
        b=1yQQ8NnD8ppq6DoX7K27m7iYezDVTbm5w1SrIqJlmdzCdnnL9ATOvIJKrM6gTsGyA4
         UExwddATESTi8m+ZT/XANWfmmBjQSstfHgPkMEfM0poJAMGYiHHvEWKjkdM6pNXbBFuP
         e6EbQkmFrggbU9EB0ojUQL9Fn8068nHlzuqeAIF27qQVIgeD7V7OtHW6Z7tIeWK9Fi2R
         F9j8oScB6Sa3GblrBJwD/mfBIMPRSgnre32D13YHwWawc2JnznfT+c0Vto8LjkEwouZ1
         y0GtcvPV/6pXrMEVib+68Kj9AIqYah6y29hiTH+UNt/+fBIdb0K2RbuqdCbcri405Wqe
         jCeg==
X-Forwarded-Encrypted: i=1; AL+hErGD4AWJf86eDU2bXojpI+8LRmEQI/V0iRuAc40NiztSbN1UN2L8sN+T8kZ/CkElhuXy1jLYKUX8tDkB@lists.linux.dev
X-Gm-Message-State: AB4q+uFVkxUCqBP8kNzf0jpMaT55qrEUW4q0HYrvbFZ0toIpOqkFUpvr
	rzuQ/ems/Etjbyu1KqU6bI9g0kgxtBfFlK40jm0KJpcXrJ+izo2HVDdaunFdSkRmncGMIR9ubSg
	tHsI/CDR5ZWXg0/rwFCkk3Xh/iKIEyhZdW7VPvYpu/P65V6a+bVib4opXoVR6pIi1QguzSpQ=
X-Gm-Gg: AZFdTZe1sWNcw/HgOlHxjBSuV3jBtce0CjL8CHiPWaAp9VU8NwsrzafKXWUnXXWX3I9
	p0AV3cuMu1o+g5eiDMxVU4FOHchhvPpqlgYs0knf7XKfU7t+9+LEOKpjEcv2XxjB6/zw4fcNQcq
	68d+UbnPMv8rf6ReL+1JDJYmqrpkzklm11rpXPMQOUPpmgXe7p/ZWiGn8zVGinGAwUCEMLHggaU
	Yp3gPFGf4QXiQr3It6taFUgYvyBncKTlTouiLvTzJ/Qze19DXHqS7pNNLhv4a0ZKMkascU+ECXG
	MMsBrHmvSzJikxBuFpyPVLsHQXxmcGgSwfoBS2FcOR6SM0HFv/X5TFaGRK8c/TguSVQHNMDe3Dl
	vwHZ2hA3Gn4KmpuRBBpU0rSEAt3/jrkCx/aasup+PpFODTCfSYsoi56+zV/6DZMQMk9aM1RWFiy
	ZWJt5WTFNi5NIPy4ywGUpP8PwldmXAmFwAknW0A8zBnUIr7+Cn4EniKgw=
X-Received: by 2002:a05:6a00:420c:b0:886:31d3:51a2 with SMTP id d2e1a72fcca58-8f274e01fb9mr19601232b3a.39.1798622032558;
        Wed, 30 Dec 2026 01:13:52 -0800 (PST)
X-Received: by 2002:a05:6a00:420c:b0:886:31d3:51a2 with SMTP id d2e1a72fcca58-8f274e01fb9mr19601201b3a.39.1798622032013;
        Wed, 30 Dec 2026 01:13:52 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm24400972b3a.4.2026.12.30.01.13.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:13:51 -0800 (PST)
Message-ID: <6b646775-df2f-47ec-88cf-3531236fb8cb@redhat.com>
Date: Wed, 30 Dec 2026 14:43:41 +0530
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 5/8] kho: expose handover status in sysfs
To: Chris Down <chris@chrisdown.name>, Pasha Tatashin <tatashin@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
 liveupdate@lists.linux.dev, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
 sashiko-bot@kernel.org
References: <cover.1798561164.git.chris@chrisdown.name>
 <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: k_yPbPaJ92tnFkxqFzEp85Ye_Y-ufco6xJRkzxGf8lQ_1798622033
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Chris,

Thanks for the series; the new sysfs files will be really helpful for
fleet monitoring.

On 29/12/26 9:50 pm, Chris Down wrote:
> At Meta, our rollout needs to stop if the new kernel rejects the KHO
> handover. For example, if it doesn't recognise the handover FDT's
> compatible string, it can boot normally with all the preserved state
> lost. LUO's incoming/state reads "none", as on a cold boot. We log
> "disabling KHO revival", but our fleet collector reads procfs and sysfs
> and can't rely on kernel logs from every host.
> 
> Add /sys/kernel/kho/incoming/state so the collector can tell a rejected
> handover from an ordinary boot. "revived" means the kernel accepted the
> handover and reserved the preserved memory. LUO reports the outcome of
> restoring sessions separately.
> 
> The state starts as "none". kho_populate() sets it to "failed" as soon
> as it is called, and kho_memory_init() only sets it to "revived" once
> the preserved memory has been reserved, so the error paths in between
> don't need to touch it.
> 
> early_init_dt_check_kho() and add_kho() can also give up on a handover
> before they call kho_populate(), so they set it to "failed" themselves.
> For example, after a kexec from v7.3 an arm64 kernel finds
> linux,kho-scratch in the device tree instead of linux,kho-bootmem.
> 
> KHO has no sysfs directory yet, so this adds /sys/kernel/kho in its own
> file, kho_sysfs.c. kho_init() sets it up before checking whether KHO is
> enabled, because a rejected handover still needs to be reported even if
> it is disabled.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  Documentation/ABI/testing/sysfs-kernel-kho    | 11 +++++
>  .../ABI/testing/sysfs-kernel-liveupdate       |  3 ++
>  Documentation/admin-guide/mm/kho.rst          |  8 +++
>  MAINTAINERS                                   |  1 +
>  arch/x86/kernel/setup.c                       |  1 +
>  drivers/of/fdt.c                              |  4 +-
>  include/linux/kexec_handover.h                |  3 ++
>  kernel/liveupdate/Makefile                    |  1 +
>  kernel/liveupdate/kho_core.c                  | 25 ++++++++++
>  kernel/liveupdate/kho_internal.h              | 14 ++++++
>  kernel/liveupdate/kho_sysfs.c                 | 49 +++++++++++++++++++
>  11 files changed, 119 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
>  create mode 100644 kernel/liveupdate/kho_sysfs.c
> 
> diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
> new file mode 100644
> index 000000000000..a535a394ef44
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-kernel-kho
> @@ -0,0 +1,11 @@
> +What:		/sys/kernel/kho/incoming/state
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		Status of the incoming KHO handover:
> +
> +		- "none": No handover was passed to this kernel.
> +		- "revived": The kernel accepted the handover and reserved
> +		  the preserved memory.
> +		- "failed": The kernel rejected the handover.
> +Users:		system monitoring
> diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> index 63ad884ab34f..26f27c94990b 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
> +++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> @@ -19,6 +19,9 @@ Description:	read only
>  		- "deserialized": The sessions can be retrieved.
>  		- "failed": Deserialization failed. Opening /dev/liveupdate
>  		  returns -EIO.
> +
> +		See /sys/kernel/kho/incoming/state for the status of
> +		the underlying KHO handover.
>  Users:		system monitoring
>  
>  What:		/sys/kernel/liveupdate/incoming/sessions/count
> diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
> index 2535606a0d27..51ecf29599b8 100644
> --- a/Documentation/admin-guide/mm/kho.rst
> +++ b/Documentation/admin-guide/mm/kho.rst
> @@ -94,6 +94,14 @@ At scale, correlating crashes to the previous kernel version enables
>  faster root cause analysis when issues only occur in specific kernel
>  transition scenarios.
>  
> +sysfs Interfaces
> +================
> +
> +``/sys/kernel/kho/incoming/state``
> +    Status of the incoming KHO handover.
> +
> +See Documentation/ABI/testing/sysfs-kernel-kho for the sysfs ABI.
> +
>  debugfs Interfaces
>  ==================
>  
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 875e1f32d5e7..7219e457b330 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -14800,6 +14800,7 @@ L:	linux-mm@kvack.org
>  S:	Maintained
>  C:	irc://irc.oftc.net/liveupdate
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
> +F:	Documentation/ABI/testing/sysfs-kernel-kho
>  F:	Documentation/admin-guide/mm/kho.rst
>  F:	Documentation/core-api/kho/*
>  F:	drivers/of/kexec.c
> diff --git a/arch/x86/kernel/setup.c b/arch/x86/kernel/setup.c
> index 19fc8e1714e6..248f8f616954 100644
> --- a/arch/x86/kernel/setup.c
> +++ b/arch/x86/kernel/setup.c
> @@ -469,6 +469,7 @@ static void __init add_kho(u64 phys_addr, u32 data_len)
>  	if (!kho) {
>  		pr_warn("setup: failed to memremap kho data (0x%llx, 0x%llx)\n",
>  			addr, size);
> +		kho_set_incoming_failed();
>  		return;
>  	}
>  
> diff --git a/drivers/of/fdt.c b/drivers/of/fdt.c
> index ecc923102622..7dadaf44833f 100644
> --- a/drivers/of/fdt.c
> +++ b/drivers/of/fdt.c
> @@ -939,8 +939,10 @@ static void __init early_init_dt_check_kho(void)
>  		return;
>  
>  	if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem",
> -				      &bootmem_start, &bootmem_size))
> +				      &bootmem_start, &bootmem_size)) {
> +		kho_set_incoming_failed();
>  		return;
> +	}
Right now early_init_dt_check_kho() has two early returns without
marking the handover as failed:

  if (!of_flat_dt_get_addr_size(node, "linux,kho-fdt", ...))
      return;
  if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem", ...))
      return;

The patch only fixes the second one. The problem is
of_flat_dt_get_addr_size() returns false for both __not present__ and
__malformed__, so a truncated reg or a kexec from an older kernel that
used linux,kho-scratch leaves the handover silently as none
instead of failed. A collector watching /sys/kernel/kho/incoming/state
would then confuse a rejected handover with a clean cold boot - which is
exactly what this new file is meant to catch.

The fix you discussed with Pasha (check that both properties exist
with of_get_flat_dt_prop() first, then go to set_failed) should handle
it nicely on arm64. The x86 side in setup.c looks good already.


>  
>  	kho_populate(fdt_start, fdt_size, bootmem_start, bootmem_size);
>  }
> diff --git a/include/linux/kexec_handover.h b/include/linux/kexec_handover.h
> index a20456b8da20..329a4b750384 100644
> --- a/include/linux/kexec_handover.h
> +++ b/include/linux/kexec_handover.h
> @@ -38,6 +38,7 @@ void kho_memory_init_early(void);
>  
>  void kho_populate(phys_addr_t fdt_phys, u64 fdt_len, phys_addr_t bootmem_phys,
>  		  u64 bootmem_len);
> +void kho_set_incoming_failed(void);
>  
>  bool kho_bootmem_overlap(phys_addr_t phys, size_t size);
>  
> @@ -127,6 +128,8 @@ static inline void kho_populate(phys_addr_t fdt_phys, u64 fdt_len,
>  {
>  }
>  
> +static inline void kho_set_incoming_failed(void) { }
> +
>  static inline bool kho_bootmem_overlap(phys_addr_t phys, size_t size)
>  {
>  	return false;
> diff --git a/kernel/liveupdate/Makefile b/kernel/liveupdate/Makefile
> index 9e339f70cdcc..4bf545ae6e9b 100644
> --- a/kernel/liveupdate/Makefile
> +++ b/kernel/liveupdate/Makefile
> @@ -5,6 +5,7 @@ kho-y :=								\
>  		kho_block.o
>  
>  kho-$(CONFIG_KEXEC_HANDOVER_DEBUGFS) += kho_debugfs.o
> +kho-$(CONFIG_SYSFS)			+= kho_sysfs.o
>  
>  obj-$(CONFIG_KEXEC_HANDOVER)		+= kho.o
>  
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 22e4d11052cc..4031d6fd523a 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -102,11 +102,13 @@ struct kho_in {
>  	phys_addr_t bootmem_phys;
>  	char previous_release[__NEW_UTS_LEN + 1];
>  	u32 kexec_count;
> +	enum kho_incoming_state state;
>  	struct kho_debugfs dbg;
>  	struct kho_radix_tree radix_tree;
>  };
>  
>  static struct kho_in kho_in = {
> +	.state = KHO_INCOMING_NONE,
>  };
>  
>  static const void *kho_get_fdt(void)
> @@ -1782,6 +1784,11 @@ static __init int kho_out_fdt_setup(void)
>  	return err;
>  }
>  
> +enum kho_incoming_state kho_in_state(void)
> +{
> +	return kho_in.state;
> +}
> +
>  static void __init kho_in_kexec_metadata(void)
>  {
>  	struct kho_kexec_metadata *metadata;
> @@ -1918,6 +1925,10 @@ static __init int kho_init(void)
>  	if (kho_in.bootmem_phys)
>  		kho_account_incoming_bootmem();
>  
> +	/* A handover still needs to be reported when KHO is disabled */
> +	if (kho_sysfs_init())
> +		pr_warn("failed to create /sys/kernel/kho\n");
> +
>  	if (!kho_enable)
>  		return 0;
>  
> @@ -2037,6 +2048,9 @@ void __init kho_memory_init(void)
>  
>  	if (is_kho_boot()) {
>  		kho_mem_retrieve();
> +		/* kho_mem_retrieve() drops the handover if it fails */
> +		if (is_kho_boot())
> +			kho_in.state = KHO_INCOMING_REVIVED;
>  		return;
>  	}
>  
> @@ -2048,6 +2062,11 @@ void __init kho_memory_init(void)
>  		kho_reserve_bootmem();
>  }
>  
> +void __init kho_set_incoming_failed(void)
> +{
> +	kho_in.state = KHO_INCOMING_FAILED;
> +}
> +
>  void __init kho_populate(phys_addr_t fdt_phys, u64 fdt_len,
>  			 phys_addr_t bootmem_phys, u64 bootmem_len)
>  {
> @@ -2058,6 +2077,12 @@ void __init kho_populate(phys_addr_t fdt_phys, u64 fdt_len,
>  	bool populated = false;
>  	int err;
>  
> +	/*
> +	 * A handover was passed, so report it as failed until
> +	 * kho_memory_init() has reserved the preserved memory.
> +	 */
> +	kho_set_incoming_failed();
> +
>  	/* Validate the input FDT */
>  	fdt = early_memremap(fdt_phys, fdt_len);
>  	if (!fdt) {
> diff --git a/kernel/liveupdate/kho_internal.h b/kernel/liveupdate/kho_internal.h
> index 5c3cc7ad784b..7ca0338cce4a 100644
> --- a/kernel/liveupdate/kho_internal.h
> +++ b/kernel/liveupdate/kho_internal.h
> @@ -22,6 +22,14 @@ struct kho_debugfs {};
>  extern struct kho_bootmem *kho_bootmem;
>  extern unsigned int kho_bootmem_cnt;
>  
> +enum kho_incoming_state {
> +	KHO_INCOMING_NONE,
> +	KHO_INCOMING_REVIVED,
> +	KHO_INCOMING_FAILED,
> +};
> +
> +enum kho_incoming_state kho_in_state(void);
> +
>  #ifdef CONFIG_KEXEC_HANDOVER_DEBUGFS
>  void kho_debugfs_init(void);
>  void kho_in_debugfs_init(struct kho_debugfs *dbg, const void *fdt);
> @@ -41,4 +49,10 @@ static inline void kho_debugfs_blob_remove(struct kho_debugfs *dbg,
>  					   void *blob) { }
>  #endif /* CONFIG_KEXEC_HANDOVER_DEBUGFS */
>  
> +#ifdef CONFIG_SYSFS
> +int kho_sysfs_init(void);
> +#else
> +static inline int kho_sysfs_init(void) { return 0; }
> +#endif
> +
>  #endif /* LINUX_KHO_INTERNAL_H */
> diff --git a/kernel/liveupdate/kho_sysfs.c b/kernel/liveupdate/kho_sysfs.c
> new file mode 100644
> index 000000000000..ca6d17233117
> --- /dev/null
> +++ b/kernel/liveupdate/kho_sysfs.c
> @@ -0,0 +1,49 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * kho_sysfs.c - kexec handover sysfs interfaces
> + */
> +
> +#include <linux/errno.h>
> +#include <linux/init.h>
> +#include <linux/kobject.h>
> +#include <linux/sysfs.h>
> +#include "kho_internal.h"
> +
> +static const char * const kho_incoming_state_names[] = {
> +	[KHO_INCOMING_NONE]	= "none",
> +	[KHO_INCOMING_REVIVED]	= "revived",
> +	[KHO_INCOMING_FAILED]	= "failed",
> +};
> +
> +static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
> +			  char *buf)
> +{
> +	return sysfs_emit(buf, "%s\n", kho_incoming_state_names[kho_in_state()]);
> +}
> +static struct kobj_attribute state_attr = __ATTR_RO(state);
> +
> +static struct attribute *incoming_attrs[] = {
> +	&state_attr.attr,
> +	NULL
> +};
> +
> +static const struct attribute_group incoming_group = {
> +	.name	= "incoming",
> +	.attrs	= incoming_attrs,
> +};
> +
> +int __init kho_sysfs_init(void)
> +{
> +	struct kobject *kho_kobj;
> +	int err;
> +
> +	kho_kobj = kobject_create_and_add("kho", kernel_kobj);
> +	if (!kho_kobj)
> +		return -ENOMEM;
> +
> +	err = sysfs_create_group(kho_kobj, &incoming_group);
> +	if (err)
> +		kobject_put(kho_kobj);
> +
> +	return err;
> +}

-- 
Regards,
Mukesh Pilaniya

