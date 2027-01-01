Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798775580;
	b=m2M2d/rkWkQeeYKxPK2OucvcFzCm7CNX63ehly/nBSkxjlDJ8m8X9FhJCWR3vNhl3nB8
	 IB2HzOBOYmrRdoPXWg4mFqhKmiSdbE4CA2wAzf0fayyo8+JeZEoQMO/UTO0xLnUdaojkH
	 0Fgm2qDJxNOyBi+4FWn9e65fXAbCO5WHG0m7ohTzv7jksU2DpKfocnazhh6/dVUvEKxq4
	 ltVIS5QZXM+NR+zi0hMFRIa98ulLgMnyHlgKKbAVwLNuzesIYqH8+P0UxXlvftEmTXKbK
	 Ck1Yj1g4hqqhUREzTwXIO2I50JCq8PxEDq5OEMIHCaMK44nPFj2q/RrMn5N/csyd5RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798775580;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=3bzbNYPyN/yCeY43umoJbb0b0n4Xx0cRAprvCWkItC0=;
	b=qPhtdIZLbYAUUzkj9H7MwNuJLP3OMpcXxW9pqckETo75wQC6F2sj534ptyvVBVFOSl8F
	 mk6U/9F6lEM1IDXMoKkyk8TsWnU+fXG4xzXP3zkOUzFMJBRJAXU9NW1M2inIQ6J/N+luS
	 SorvKMaWHOGwQBBYnJaceQZF1zaONvVyHBvFmqQojZEP9zaQuDoWK7f5q+dkUuKEhHETS
	 Xqcj1vyMDMOkfhLjs+mm1n0DjJXAO11fHXxbR3hZT8En6QVUphQ7RNPbVlPK1y5fiK3yX
	 lacmKNDZBdv0+Owi5I/a2CBP5G6YA9zmkv38iL7vELYFJ/X25N6O1urtKMoZqQXKQcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fj7DKE0n;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEA5606A31F
	for <liveupdate@lists.linux.dev>; Fri,  1 Jan 2027 03:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEEA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fj7DKE0n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798775576;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3bzbNYPyN/yCeY43umoJbb0b0n4Xx0cRAprvCWkItC0=;
	b=fj7DKE0nM6HEm4HBvy8ExEGubAU9yYbAxJNuqapTnVGmXv0qO80yQiGiNYNSluZ08pIrUj
	Gqu1QPWN7Ir2gTfcbma8aXc9LQRTGGLFhyilmUNkH6ViIrRLpnFKAbB6rqQptc0pXWdfs+
	TeqetAE7eSQrJToEe727L+MzRv7Db8I=
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-539--cxuAR5_N8G7z2-B3AZV2Q-1; Fri, 1 Jan 2027 03:52:51 +0000
X-MC-Unique: -cxuAR5_N8G7z2-B3AZV2Q-1
X-Mimecast-MFC-AGG-ID: -cxuAR5_N8G7z2-B3AZV2Q_1798775568
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso6060995b3a.0
        for <liveupdate@lists.linux.dev>; Thu, 31 Dec 2026 19:52:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798775568; x=1799380368;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bzbNYPyN/yCeY43umoJbb0b0n4Xx0cRAprvCWkItC0=;
        b=ceTzj++rk+up5Kg6WW28JKqRgIeQNdE7h/XB41C/G5/ecFZvIbKgj9zpRnwYUOZTmW
         q4FrBgG4Hzi+mnut+7l0L2z0xSb3k5uTrVMgqBAHqyH88Duc+nYDX+XAYLjERI8VslVn
         JTrn5Q6f5bIA+DlttHEo0Vm7fHVZoiYtZFGvXLgpvgPXyqCAbFXFGC8JRPV2HUlTNGY+
         lMmPHCISmkuqhDSiXrhY+k05Z9SMxgevjKtJNZ1+UvBKUwsl5VuVnM/fGBLUAotliyp5
         xzwXydw5LysV/s0eS3qOvheZLrGfQXnF1w2CjAwA8cqj/0RGWD1yhqm6S0ncTZi2bX4V
         hmDQ==
X-Forwarded-Encrypted: i=1; AL+hErFkxzxhUOpj6TS8/oiaPZ03pZ+fhaX8TOMr3hvFxWBdv1yLE8/s6Y6fgiEUxAfX5Nix9F35WicNTftV@lists.linux.dev
X-Gm-Message-State: AB4q+uFhhdBMy+1uYEb6hcyHa82NIS+4IUmNt8P4faX4dyhR57gjFHGI
	6S8kxpEJ1YITdQb+nm5L7o2b1cRen/BVi0la9R2Z3PRUs0RyZojGX69zyNORhjLIhnUx2iXWXHt
	593HlGKR7FmhSMJLTMey/rHJhzVHylnMiz4bH8vvLZmnjJY77YU3lMIvtZIIHPlE=
X-Gm-Gg: AZFdTZe3PpNgIUeM2uR66br22TCp6sU5SheVoap5bz4VjmO1Cwx2eVWLZ1DEw5zbFAy
	OKZfBlflb/FRn/jOyafPRbjfnZi9Bl0GN9nn//DZ3WAFLQ9MVCyC1/A02shOf1LQ5OobU9jwm1Q
	hvtu+7QptkQKuvM3u4Luei5aTwwALFRSDOXpoygCNSNUHfwk6pdYonlcB7ycWw2r4MDMuoB20bH
	IuXyNvAYHWj4VVyllsRU7+FBY+qJ/36djMKIYffN+kWKy1nCSiclvxeQdTA79Uuccy/2OGBzM6x
	mhk4PGjzvhesZpF7Q1ZKMM+abdxLhT5Mqck5lqWytqKCYj9gEOd2VGg9XGvUI8u2jyBQq2pEYb3
	tiCa9hcHBE5fKo0dIAQDKqukLmaxo8yexJ4ULEQ8ZSbsoJzHqV7t2SmGGmemOLOyD+GS2NYlkKe
	MlxqbYr5YoAHJPWXFhkIK+L/NTYRlrnGJ+PzkhPswiszccJ5gwZTo3pQ==
X-Received: by 2002:a05:6a00:6c85:b0:8e0:cc88:c39e with SMTP id d2e1a72fcca58-8f274c64e52mr22556684b3a.10.1798775568373;
        Thu, 31 Dec 2026 19:52:48 -0800 (PST)
X-Received: by 2002:a05:6a00:6c85:b0:8e0:cc88:c39e with SMTP id d2e1a72fcca58-8f274c64e52mr22556678b3a.10.1798775567964;
        Thu, 31 Dec 2026 19:52:47 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:a412:b717:4b37:5af0? ([2401:4900:1cc5:c01a:a412:b717:4b37:5af0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246273c8dsm27507499b3a.41.2026.12.31.19.52.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 19:52:47 -0800 (PST)
Message-ID: <b3f4cc42-1452-4025-84e2-ee3bcce59b6a@redhat.com>
Date: Fri, 1 Jan 2027 09:22:34 +0530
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
Subject: Re: [PATCH v2 3/3] of: kexec: remove stale kho properties even
 without kho support
To: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org,
 baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org,
 saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, liveupdate@lists.linux.dev
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-4-tatashin@kernel.org>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <20261230185325.3308678-4-tatashin@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 3GUwpqFYCtBSkVAg0DRYbZiGVI_ksR9pBctRNq2_CiA_1798775568
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Pasha,

On 31/12/26 12:23 am, Pasha Tatashin wrote:
> A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
> properties in /chosen and can reuse the memory they describe. On the
> next kexec it copies its boot FDT, but the code that removes those
> properties is compiled out. A third kernel with kho enabled can then
> try to revive state at addresses that no longer belong to the handover.
> 
> Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
> new properties only when the current kernel supplies a handover.
> 
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
>  drivers/of/kexec.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
> index bb4e0d9bfd38..e6ccc66df002 100644
> --- a/drivers/of/kexec.c
> +++ b/drivers/of/kexec.c
> @@ -258,7 +258,6 @@ static inline int setup_ima_buffer(const struct kimage *image, void *fdt,
>  static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node)
>  {
>  	int ret = 0;
> -#ifdef CONFIG_KEXEC_HANDOVER
>  	phys_addr_t fdt_mem = 0;
>  	phys_addr_t fdt_len = 0;
>  	phys_addr_t bootmem_arr = 0;
phys_addr_t fdt_mem/fdt_len/bootmem_arr/bootmem_len are now
unconditionally declared, but with CONFIG_KEXEC_HANDOVER=n the
function returns early after fdt_delprop() without using them.
This triggers -Wunused-variable and wastes stack previously
elided by #ifdef. Move declarations after the IS_ENABLED() check
or add __maybe_unused.

> @@ -271,6 +270,9 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
>  	if (ret && ret != -FDT_ERR_NOTFOUND)
>  		return ret;
>  
> +	if (!IS_ENABLED(CONFIG_KEXEC_HANDOVER))
> +		return 0;
> +
>  	if (!image->kho.fdt || !image->kho.bootmem)
>  		return 0;
>  
> @@ -288,7 +290,6 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
>  	ret = fdt_appendprop_addrrange(fdt, 0, chosen_node, "linux,kho-bootmem",
>  				       bootmem_arr, bootmem_len);
>  
> -#endif /* CONFIG_KEXEC_HANDOVER */
>  	return ret;
>  }
>  

-- 
Regards,
Mukesh Pilaniya

