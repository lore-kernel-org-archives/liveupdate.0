Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798777907;
	b=szML0vdI3aNcDgmr4XVNizbWWg8hp7jhZQS7HWwKZUr9QRvPA4WvEiIIVFECqK4wo1Dd
	 w6QQV0p4EyU6HV0hkqQLJVDSnNd0mybix3QlZ9Gknt1PiewA41cg398f/G+oquLYctlMs
	 vVbk1/QDZ8xgMCbcarSzl7THpKLDGoDTGnN9FiJP4MwzDkE/SWGl4l54yCsKVIeu8W7qu
	 BhdxWsA8w0z35gH6X44ZHkulxiWoEC4WxRm7D3O4veCbwmyz1EN/OXnySXCYFHzppGIxo
	 yP6BjJydKfwioh79osZ1kDbANoGT63zkuBfr0pRM0L39tOR7eitUvN4b9bSxdcKWvvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798777907;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=TlRrDi/ZBWSFlJbIKYRNsm85TzJLW/STSzK+yepbXog=;
	b=EfGu7+bCRFgMIC2+9yY2Ve3utsJZWg9E9hJr1XZkUYnHmuyYfruLmoIXrsbyM4LG+G0N
	 PxogKbdr3DZAQnp8XANUKDIMb1C1bYScyj4m7duTAr/C244t2ts/47sgtoQefEO4JqQZz
	 fvEHtY2O3T6PUaanH8EELsai3drDMSLzmKrxSO2wcwKXlQtY+bjZ092gwugtr9fWtSukq
	 Jhprm/6Q4fK5xu6uFDVMj4+szJNfwZHP5odID9iBi+L7G4BBpEJSNhbSO2IxcEAT5wfl/
	 OdhDahuuKbY3XSs1w5Btaw1IGuRvd+YW8x5hfIoN4iFDWJcuUEHnC1actt/mD2QzKeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CgQB0Yh4;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327C2606A685
	for <liveupdate@lists.linux.dev>; Fri,  1 Jan 2027 04:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 327C2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CgQB0Yh4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798777906;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TlRrDi/ZBWSFlJbIKYRNsm85TzJLW/STSzK+yepbXog=;
	b=CgQB0Yh4gD1xUOIz/8vI6M8ORbGdhz7R4H/9WxfJdZRUVP4IgYUUqwysTle9plhpw6h1uq
	SY7Q06hYh6SYHwMggj7owjen2uGHwq/2DAxdXWRLOLCNmvBmEtKWxNKrBqDOUFtqb4DumF
	PBhto3DUzzg6EwGfHTvLpgnbZ1xde2M=
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-634-37CQpg1TPUuDsqiLg0m_pQ-1; Fri, 1 Jan 2027 04:31:43 +0000
X-MC-Unique: 37CQpg1TPUuDsqiLg0m_pQ-1
X-Mimecast-MFC-AGG-ID: 37CQpg1TPUuDsqiLg0m_pQ_1798777903
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so7090779a91.0
        for <liveupdate@lists.linux.dev>; Thu, 31 Dec 2026 20:31:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798777903; x=1799382703;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TlRrDi/ZBWSFlJbIKYRNsm85TzJLW/STSzK+yepbXog=;
        b=T+I1MatFTlA4HEvqcfxq4reYW8l0PCigILvW9TSCTvsb+2kiARlBmBJy1Ijd3btAbP
         tVgZBZqg+0hBH1sYn2LJ5QsiVbGgQ/OEWPwhjWtVemfVwWEHijwPDBNtvnT6bz3U45KB
         dVwyc9UaJQ0wYKXX4QxPxBTIFUJ/+GQzWJlZdX3bMwmSs5ijuCTFahzhPIrRfMrCSELK
         YDVfShhEDIsMpOZtxr8NtQM2ACdseW4kbtLo8teumpNT+057JmDxrOQcJAwBZgIKxffd
         Xg2ulTv/cicm3mpm6hczvKY5YAQU9UrFofheMgGA4+PUtmPIGpHgKPxO/ZRzVZEtw2Na
         O6FA==
X-Forwarded-Encrypted: i=1; AL+hErEtig8wQNICZhxrrcL4bNz1uRx7A0Ta/3o9YtSvJzCpS1fI7IOasK3mLqMdK5jp36rPLRNC8V+wDWY2@lists.linux.dev
X-Gm-Message-State: AB4q+uF8AICTWyaBRyFpwkWQUkcOCXZp+gHN+T2uizUlRgRGuYz7uh+N
	EIx50Hil2tB3KZz1v2Ybm/aFQjueoRdJiFQUxMbnKea2GJdw4i8DY2/6gLi6uaglDDF9bLAQaBA
	l8gtXPqs+BsRj8dWtGGFPPxEHpm5pF3qWk0fkS1uFVHtNrTQ9dENqHyUfSJ8LM9M=
X-Gm-Gg: AZFdTZesvWgQeQGJuzJtcygq+U/AomYgr8vb2kR7Tgh7tuJzKGqHWUhF7NkCOyKOTC/
	fGMhIzVMG+e7BfH+9BSpbSma3VdCeogpsiXyyhxcvUl4lrRgifZuaJikCe7FoIXUSoliiWmkNEI
	pXuT1zCrmRmj0MAxksgVPE9mFk/eQqj+UywpTuJYog8wi8HoQeFlarGoAn8VmFzVy61/pQzrlEN
	7R/7zJiJKWYu/15jTSzRnDxHdv3/O2wLpUMHyucXIgEWxC/ATTEsb5nkmYuUO4bQJIcV5e4448x
	wzW0hiyAhs8pCvft5kocpfz/WSPC0XXD3Pjhx/e/lHxVcio+VreZx2tcXcJqyThOmXw6Q8j0z8M
	/xjzmjCsowTQ1yX3V1yPmD2fW5AoxAgMdZkP/e2N9/pSn4IpoePRKrGMz6RC95PVAvg2V7FRW4b
	5ah+8C4uRN6zT0MPeAdGt9NxzcwtBxKoZJo/CMuqR+UpYYNPuMn8QbLw==
X-Received: by 2002:a17:90b:4a12:b0:3b9:c457:2c98 with SMTP id 98e67ed59e1d1-3bbbaeb5609mr23949399a91.5.1798777902315;
        Thu, 31 Dec 2026 20:31:42 -0800 (PST)
X-Received: by 2002:a17:90b:4a12:b0:3b9:c457:2c98 with SMTP id 98e67ed59e1d1-3bbbaeb5609mr23949380a91.5.1798777901815;
        Thu, 31 Dec 2026 20:31:41 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:a412:b717:4b37:5af0? ([2401:4900:1cc5:c01a:a412:b717:4b37:5af0])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bd26279561sm2931960a91.11.2026.12.31.20.31.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 20:31:41 -0800 (PST)
Message-ID: <d22cd967-3b61-48a2-a406-fe9a3a7e365f@redhat.com>
Date: Fri, 1 Jan 2027 10:01:30 +0530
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
Subject: Re: [PATCH v2 1/3] kho: read 64-bit subtree properties with
 get_unaligned()
To: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org,
 baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org,
 saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, liveupdate@lists.linux.dev
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-2-tatashin@kernel.org>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <20261230185325.3308678-2-tatashin@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: nRSj63vxLI0gho1ipa-hN5JCFqrJiHAVmpR6TGEahLg_1798777903
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Pasha,

On 31/12/26 12:23 am, Pasha Tatashin wrote:
> The FDT guarantees only four-byte alignment for property values. The
> preserved-data and blob-size properties each have a 12-byte header
> and an eight-byte value. Their values are 20 bytes apart, so one is
> always misaligned for a u64 load.
> 
> A regular kexec with CONFIG_UBSAN_ALIGNMENT=y reports a misaligned
> load in kho_retrieve_subtree(). The same access can fault on machines
> that require naturally aligned loads.
> 
> Use get_unaligned() to read both properties and to compare the saved
> address in kho_remove_subtree().
> 
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
>  kernel/liveupdate/kho_core.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 055e0fa3e604..0c7dd2e9dbb9 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -1176,7 +1176,7 @@ void kho_remove_subtree(void *blob)
>  		if (!val || len != sizeof(phys_addr_t))
>  			continue;
>  
> -		if ((phys_addr_t)*val == target_phys) {
> +		if ((phys_addr_t)get_unaligned(val) == target_phys) {
This fix for the reader makes sense to me for old FDTs already in
memory, and AFAICT it's the only thing that can help there.

What I wasn't sure about - unless I'm misreading kho_add_subtree() -
is that the writer still creates that same 20-byte stride. So a new
kernel writing this layout to an old kernel that doesn't have the
reader fix would still hit the misaligned load on the old side, IIUC.

I know a producer-only fix can't help already-persisted state, but
FWIW keeping your consumer fix and also making the writer emit a
small dummy property in between (or otherwise ensure 8-byte alignment
for the second value) would give us coverage for new->old as well;
otherwise please note the limitation for updates.

If there's history for why we keep the layout as-is, please let me
know and I'm happy to drop this.

Thanks for the series.
>  			fdt_del_node(root_fdt, off);
>  			kho_debugfs_blob_remove(&kho_out.dbg, blob);
>  			break;
> @@ -1717,7 +1717,7 @@ int kho_retrieve_subtree(const char *name, phys_addr_t *phys, size_t *size)
>  	if (!val || len != sizeof(*val))
>  		return -EINVAL;
>  
> -	*phys = (phys_addr_t)*val;
> +	*phys = (phys_addr_t)get_unaligned(val);
>  
>  	val = fdt_getprop(fdt, offset, KHO_SUB_TREE_SIZE_PROP_NAME, &len);
>  	if (!val || len != sizeof(*val)) {
> @@ -1727,7 +1727,7 @@ int kho_retrieve_subtree(const char *name, phys_addr_t *phys, size_t *size)
>  	}
>  
>  	if (size)
> -		*size = (size_t)*val;
> +		*size = (size_t)get_unaligned(val);
>  
>  	return 0;
>  }

-- 
Regards,
Mukesh Pilaniya

