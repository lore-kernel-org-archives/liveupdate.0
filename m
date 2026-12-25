Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798226292;
	b=GRfZmigS4/Q1qgIGIizKi38Tt244V4o0Inlf3N+3NaeRXzJXPm0lcBA0oSafR9hsQRD0
	 eRNGsgFlfDGbzGejJwJcbjWmUFG1xTZBjqKfVea3jBQK7MYoBaCmGPIhW5TtTU7KMV6bd
	 fMZxWnH8Rvpa+I4q9s2WSPENOQIDDrdh8q/KTCPHETG88+PmFUIcSwvyDXtvXjNMvUpg6
	 J8pkx+9LnN3Xlw0+hRtaVLDKnF0xlnxbHFkUmFLcxObXMzMQ6dDahY9ijB2/Uowdn65+P
	 6dEJjMXefujogtCPa0fJsMphOq35+iZTE9bGhcssXujmV9WsM81pZqMuqd3mvkApxQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798226292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=OPf/b/287zdqpl+FR2AMLxUQQqTnVNKsr6W61NuuGQQ=;
	b=ClR27NkJ/XRNId1CdVUh7Z7WZ4xs4sbQ2zHrT9cun1d5xfyKapBu5sduH+BphGlOPy3T
	 CqcjAkojv3KpNDfg3oV9wml1J2qAu2Oim3P2kET/Rn/d8Hvi7ISp+ly00sefZIZgm1Dtu
	 6UTQekPi38AV9nL190jcfurEQmPjP88ZcEKIHE7fyphUcPepMgDFCLK9iyOHuGoNPQQzn
	 3ZLrdkoidH3q/khM6OTP2WZ2Vv0tmP6lmxC6NU2KpRAWgd0uFLL4jP3fVj20UsMnNuS9w
	 8hKuBZRNGiBbm0iuY6PCzEf6WZ2QfhIMXh7Kybb0XfYNZ0A0IMpQTv6mU0eczKXbmrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YEWWr4LW;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95BC5606A31A
	for <liveupdate@lists.linux.dev>; Fri, 25 Dec 2026 19:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95BC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YEWWr4LW
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so34781325e9.2
        for <liveupdate@lists.linux.dev>; Fri, 25 Dec 2026 11:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798226290; x=1798831090; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OPf/b/287zdqpl+FR2AMLxUQQqTnVNKsr6W61NuuGQQ=;
        b=YEWWr4LWtvZelGcW8WOtCRr9OTsijj13IiL872hnX6WRxd0Z+Jhpglt66t4/AgRv86
         NknPZuAYrwydABkvYoEltcJrR3GGoe4fHZXhCS/v0SyvQvY3xUXRSaAK4tGI31PzCJNB
         Iz1kA+1hsNe9s6xSwVdd3plPWL2uYjUUS/LVg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798226290; x=1798831090;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OPf/b/287zdqpl+FR2AMLxUQQqTnVNKsr6W61NuuGQQ=;
        b=C0xJbwZ7es+yFGvFbwuOshhH4LeYCi1i1N1Jx4BMRkns1/l5PRXq21MLPvNv539VfH
         lBcyZGs7viOWzK3a7nIy82PMGrNruvT1k3AC4YEip5k6X/ykru+IpGE7/pOu+ahQRxjC
         8JCO6uHKcj/y/poA+7MpBFp3mQqOwMBd7dmELuqkwSwNCFrbgoyDh4vLHFYUGaSf+Ux/
         FfnnsOlYh0UsbFWbGP5OFfqsmy1QqjFz2KPjeDevvveAIZb8Y6FT4k5lRtjZOB9eSI+D
         rHTKZwG8hW1b03MjVoWv1ng0OPZrsDCamK9d5Um0+IwifUOt/JLPuHd4+Vjkm6Jb6Tl8
         Tewg==
X-Forwarded-Encrypted: i=1; AL+hErGaGdscTPwMpJrxkQLmx8rgyyVCzmlg+NhgvfxrfAqvnvDvDkPBGoq2ZD0HpzpC+lgCu1rBpv11tQxH@lists.linux.dev
X-Gm-Message-State: AB4q+uEWPqK8RnFz5AFi8CHarJs6ebXO5qZY2SEyxrcvu/DCqgkrTTFu
	hsO29MAW1J7Js1+3MZ7tJTYR9UblyyfZJceVJs1VBsH1kW+McS6DTqfVvKAG0RL4+oU=
X-Gm-Gg: AZFdTZdN/fX4zX8l01D8DBM+eGI77NPM+J8H7axOGDpgIhXjpxzfwsrLoIyhlehHSG7
	ulzzd2a78XiScfcYFM5VlVJ2nvb6yalF6avd01Dx8G2SiqlmFyQ/Lv+SjIJkOsqzN0nmUB7TY1i
	w/CEW8o0w2NF7o1O2KmNLINzJvcjn7kAy2BFcsWRvwFM+K5lE+7SgV1y8NXlNczhdDwPE5PDLGR
	mKi/O7pfQkaEFKmbgb5GgKqLvkL6+xPlNFhiiZP5T8REv5lWwp6+XBJHEx7lHWJnCp9p5oppx+I
	F6GqfxrZr5WGL0AEXjQZQDEYklvMeKdr6nthWwUsci7D/wBaJLpfdX8RR+ZpPcLRLpHhS60WgFX
	/X8TY2E/xQK1Q/hQqGEO95UvH+s+W0DpO5xS1nqu+Q3LG2g8shoXa3umAMdQZmAP6a3E/DUtIvs
	YfNCmbaaCBKBOa0TIPzfNLbi7DtQ9kTWeKcf68CbgBah9cjcgrP3Fa3V54B71TVXLxJKzVS+YBm
	eK3+z2qooOisBa2X00fLFtKS/1Tp5xKpXgmoSUiKweNow5v6P+cGzpi85X7MFekezvnbNgEdoW2
	c1VsAu6fy/iq+/5602trUzsuxK7wS9u6AkIR6ikrMfLqSKYF3WRsuDDsfv0JdJpI6eItNbQmfVw
	agU6TLFqSMTpQpHTi9yFQvTO3iKASs99Fhy5xZs1LC0GzCNQL5RalweB3t7Z8tpQ7xfvNB/Td+Q
	2IoQ47U0vX/Tr/HR4oglgobBqkUQC4CoveVcs/PHxqsGfwX2OmQp+cfttiVin5pofC8omo3Gmuj
	pLI7ALi
X-Received: by 2002:a05:600d:8:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bdcf8ab6b1mr149024795e9.18.1798226290004;
        Fri, 25 Dec 2026 11:18:10 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm263221075e9.0.2026.12.25.11.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:18:09 -0800 (PST)
Date: Fri, 25 Dec 2026 19:18:07 +0000
From: Chris Down <chris@chrisdown.name>
To: Damian Dinoiu <ddinoiu@amazon.de>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, David Woodhouse <dwmw@amazon.co.uk>,
	Evangelos Petrongonas <epetron@amazon.de>,
	nh-open-source@amazon.com, liveupdate@lists.linux.dev,
	kexec@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH 00/13] liveupdate: cpu_preserve: Cooperative kexec
 for parked CPUs
Message-ID: <ay7Bb6ZNOx8ZN1ji@chrisdown.name>
References: <20261224124132.27270-1-ddinoiu@amazon.de>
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
In-Reply-To: <20261224124132.27270-1-ddinoiu@amazon.de>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Damian,

I think the general approach is right. But I do have concerns about that
every CPU parked without a workload is now taken back at boot.

Also this oopses at boot with BTI:

    Internal error: Oops - BTI: 0000000036000002 [#1]  SMP
    pc : cpu_preserve_early_init+0x0/0x124

Damian Dinoiu writes:
>This RFC presents cooperative kexec as a release mechanism, but it can
>also be packaged as a workload. The incoming kernel would then look for
>the CPUs that run the cooperative workload and release only those at
>boot. Cooperative kexec can also release the CPUs of other workloads,

I'd do that. With this design the next kernel can't tell a CPU that is
waiting for it from one that was parked for something other reason, and
userspace cannot signal anything either :-) That seems bad.

Thanks,

Chris
