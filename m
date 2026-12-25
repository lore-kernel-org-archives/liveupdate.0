Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798225698;
	b=QF0bSDAKKfI6yHHA5cWdjuBA6dAL639bRPVt30OrJb9Ali64aOLsGRdRerRGI2Z00mi1
	 0uFvU4LjXbHXDN8VoHZyonG0AZM/EukSGlaU5eNCnEUVXGW7QcMbh8ZJOUFWBkLJQqZtK
	 erep625spzoIxERDzqdJ2mgoSQeZT4kVlKPPyUbNejzQ80FiGVQt5MNhk9CSOHFAmQiBK
	 qjZt4jNN3TdOAc3P0U0cA8QopNpn1c4yn9b9E4QXYzQKJ/otHLgumvRoBqj16xJNutEsc
	 V2rNxo8EFytuxJpAOeWhuMkDN+4GE2LNnuNrmE1+hpOP/Q85gLfuSBYOR7WMAPjCRLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798225698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=aJBrfqX069I1In1r4y9MrYv9QbM7aaUDEPqJMm0Z2Qs=;
	b=k1yyzrxvYaKs5mKyVC+5ZgBPHctAFUxInULMrNkT6FWkB5af9oLX35EEIsM4Hqw82LvB
	 UyAEM0YC5Ho/Nho6+q7kOWZDaPc/NeXG9rjbwMPfPsdh/gZNGRdnhi9ZQnnwEkE14pXzf
	 hJswMDLo+FIq2E5IJRliOZ1N+2YXt91eo8SXDlNPrkCPMuI6ae9muqwdrCXy4AA3t9RwC
	 PlrFDRWGXSAe/KgYV2iO5LbVJdEJroAEJvEZP84WNh4aWOYP6kEi+/6j5gA5kCaxe8DsG
	 D2/arsgsrF9tSmuZp2OIuwsqpa7Lf30lTw2vqmtNdi5/GZdgo0OG6//pt30P2ksOrBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Sn2i9QCq;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7743E606A320
	for <liveupdate@lists.linux.dev>; Fri, 25 Dec 2026 19:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7743E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Sn2i9QCq
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso31825895e9.0
        for <liveupdate@lists.linux.dev>; Fri, 25 Dec 2026 11:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798225697; x=1798830497; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aJBrfqX069I1In1r4y9MrYv9QbM7aaUDEPqJMm0Z2Qs=;
        b=Sn2i9QCqLZOV1kKJcyO0RybD7c34Jkw9PsOlZ0ouyz8jtNVLlE04qcni4IjUOwm5py
         eAVhtu4E3oQgjj0FiqJrrzSh44wpUsRRQcR8hEB1VFn4h7BdM85TyOUyoZx2TwpnDaJs
         HarA0TVPXF4ZwvW4eaFuFFLdPfSisSlzgzgk0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798225697; x=1798830497;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aJBrfqX069I1In1r4y9MrYv9QbM7aaUDEPqJMm0Z2Qs=;
        b=sNLbBX/qv/NR0bOjZEQmCsg8sjf7GpFKDAyCbZll04g8pbm2GYdulUFK5E6pm0/w9o
         EKfmGAOSbhAdTuHko8Nl7go6qJxZLl6yQHAETtPWziEu5y7SegBm8qOtOoMW5ssnkpmE
         Iusk42etFYOx67SW1fPn1kV7bunxc/AtnVZg1VjakK9G0ToT9kB0UseP+nyVZM8/5cYp
         t/euBmdyF7LsERhE0EF9V1T0W1V+SFzK6y0Q/uc/SYj8Yb/AApMiWHQZ1yV3Q9Tiq9lH
         GSKPFJdZjg31Q1dtNDerlauGWZMYaw+MG4NYd8GtkpN7Ixk5UD2dNCbrzhSxRiNUHVP1
         1drg==
X-Forwarded-Encrypted: i=1; AL+hErEYB7L3P0aOlxSV6t9S440kW1Cc+NVdqXxUJ0EeSKEn88FEUQAL/0z+fb0YTdfgjxA74BIdsHzPnbef@lists.linux.dev
X-Gm-Message-State: AB4q+uFWHfkanQ2TWy9EiEkrw76HNvYjcPX4Pm85q9zPSORW4KtfpEpp
	aCXEhynZLHCbXYXjUTVKYSxopRht+kzJfJ7jp8GzY6BhXuINcCYcgTm8RgkaX/BHc9U=
X-Gm-Gg: AZFdTZdgsJaKOQ2I/Hko3t0Bjvw1WgZSvj7KAaWDiSw6eS/aqi868GOEtcEVcgrSc+5
	JctjXwgtKsSfS3elpCQgW9To9mcK5oRO/DWggIWJgZNVd02tUCi05Fg+O9Jufy2aHuQYORv/l+1
	gsjh6jD8CbwIRpzeXCVf731lYQ8H+90/Jy8v6DaD6gptgEOVgyL4BcfD9k+2RLwEDI1str6JmEQ
	MQI5oiF4/XOHDjeApSB0wo+wCfRLebc3wUmmxuSFIxmTNBuUMYIdMXVCDggYyiyDs5K3wgfxkot
	Hw5J+G+JioRMjztbj5l100F3SJHGnmkhpbZFwalNODahWU6yzax3QftTNB0gplbjgz71vqX+Jg/
	IaXHYXVp1jn4iV5SDU7regv1sW78qv7HD88GblvB+D4yzwdG8EyoCrUN5prm+3KyJL9aVd0GU/X
	hqD923+mJVM4GVOL15nGHGeBQH4vs7kBjHrIoIGf2wZOaf1qpX/mzBV3P6nS/U9o5l40snt32tA
	Y7TpJW2Vt1vmoT0mTSKHeWh5qTtX+EU1clEvhHOw38cd2R0k4eTUw5CbPZrcjz2idezOx6CpHrT
	ZWSvmpA63r5KR1OZKRzizX+8hNfcyOkD99f4ir9I6XB2dKh0hYY+6kAfpo95dRoEqaN5gk73aPi
	p2g2LU+6PJ3y+m/igq5P2+qr+t0aG1exIBuIt1FRkCdi9YJoQI2HjK8Z7WENulL5TJNXf6EkFty
	MY1nsx+0ONdom0H0aetooJju6d7PwtlXNzf2+F/RL9f5M0lguVGePv8RNiVOO7tOm3LShECMtt+
	Q2WDJwh
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr207356205e9.0.1798225696016;
        Fri, 25 Dec 2026 11:08:16 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm390163505e9.2.2026.12.25.11.08.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:08:15 -0800 (PST)
Date: Fri, 25 Dec 2026 19:08:13 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, arnd@arndb.de, bp@alien8.de,
	dave.hansen@linux.intel.com, david@kernel.org, mingo@redhat.com,
	pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org,
	x86@kernel.org, baoquan.he@linux.dev, catalin.marinas@arm.com,
	graf@amazon.com, hpa@zytor.com, liam@infradead.org,
	linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, liveupdate@lists.linux.dev, mhocko@suse.com,
	msalter@redhat.com, nivedita@alum.mit.edu, vbabka@kernel.org
Subject: Re: [PATCH v1 0/7] kho: fix vmalloc restore and harden early boot
Message-ID: <ay6_Hbr1HECRt3L2@chrisdown.name>
References: <20261224202839.438231-1-tatashin@kernel.org>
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
In-Reply-To: <20261224202839.438231-1-tatashin@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Looks cracking, thank you. And I like how you preemptively labelled it v1
as if suggesting more versions are inevitable :-P

I have one comment on patch 3.

For patches 1, 2 and 4-7:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Happy holidays,

Chris
