Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798782968;
	b=eLWtZ706DNQxxQGKDL1SjPtnoHhnw+bTILOfXaaH+w1i/M9EI9TBXr5cqGRk6vnB/Blm
	 7ub3mNNiLJX+c7T6CJK+BhQwfzRSdVVv7ACi3msxLVdYsNxETn4ABLmgHL57f5g9H4K8t
	 HZQpixYnDyTxkso/ByuN57Bz8km1mGIUPaJLzne+s07ixkMeOS8fDoUag4LNIIAmad/hx
	 36uJfgU06yqlTZ893kyalr1p8vpTzCsI/3hIpY280TYehjFp29MKOw0kIhPppqLM8O1AJ
	 6Di2jpMs1oigSJoK3fd2cxpddbLSa+kGWLnqh/EJHF5ABTE+d29r0gKtRABgDAbR3WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=aFBE7sbIbLvw/gD6VN1HTd7IkI57DewpDEdgKM0hpG4=;
	b=Q1YYSqg1PABfNeB0T5Q/JM3kkVa5Wzu77AaM+wqzBr95yL3XIxeQjr+tWBu0/sOCDdex
	 pgosHiNLpioj7g8qx4i09lcNN1tpRCkgfGu7x7SAJtivNGVwBlJD6H0mI81+RLuvUnsdz
	 SfT5L/2aS9pBHhvYkhupHILx9iSKJA2c8byFtiglu0IzIbiNBr71ReWKQOZyYstihCa+0
	 C8uzGacw4H4dEs80chz2ghvYURe/hFVFo8CJhqrp1nGdUyMN2R66epEnnJFibA6nTOxTv
	 r1Ygm2JNTDlfwGKV6fF+lj7FER8FfiycvvfIvW9bPmC+6BCWZRNmSiQiGUSyAyD/qpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=et3E2tMs;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18254606A688
	for <liveupdate@lists.linux.dev>; Fri,  1 Jan 2027 05:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18254606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=et3E2tMs
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so61495045e9.2
        for <liveupdate@lists.linux.dev>; Thu, 31 Dec 2026 21:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798782966; x=1799387766; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aFBE7sbIbLvw/gD6VN1HTd7IkI57DewpDEdgKM0hpG4=;
        b=et3E2tMsnBJ04YtS4UJHiYp2uCgsueiqbJ4XqJ7oYyyrPzkUi1vn3+fWilDIFGvuk1
         YNzx2SK7yV6QJJpZ907nTHHaYDU0fQ8qxpVGvmIYkAnCQNMJoJ+HmjYzbaKkTvcP4odi
         FrlKUq0c2K+Ae84IPQNaOUIdkAgr+PYyhGzqE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798782966; x=1799387766;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aFBE7sbIbLvw/gD6VN1HTd7IkI57DewpDEdgKM0hpG4=;
        b=vQUYaSKkc7S44ZOgV3BJpc4DUbkpzDQzKP2TA74aHdgHmLYVr9PHA1ifcw08iVuyYV
         MyqrT2ncUEzQM3FzfYgqW8OLvfwyA1Ft6U/UDfM5/o6Saab5flfM7Nxxc+MdkRe7d/xD
         y0kTb3cJ98Yhs9Ufd5A9FOocRZrMAyANe17+WtdhL0EaVQsgadXq8n4i1MmMnlLJeIdm
         JGdYn/Uxdx4CDm1NaqTKPceSZFhP/EsvRCB9GhBwUzCRJuTQI0rOzc6P1pHn7XcK9mDA
         M8PiqbvhUuBfXA8z5vXhmkb4Daib/gOIcT27353/R4vEEYr3hcnlyi8rUK+kD0D2Thl5
         GNiA==
X-Forwarded-Encrypted: i=1; AL+hErGvSFu4FwDb3bkbbqQgZVJvG25kRE2tUMNVJ4gWjM5sI3IxLvjqOif4Ksqakdbjj2B+g+ovgEGPvpuE@lists.linux.dev
X-Gm-Message-State: AB4q+uGwh5MOMERsjgoIqQ6zKuRAgLvrx1I3ufhqWNDgq8ItJaRdiq2d
	cy1c4jv0LJFSSzWKtmGMF4AyzwlF82+kOv5FrVeEut0G09RBMKjzs8piYQfFeHCWne4=
X-Gm-Gg: AZFdTZeEVn2cUYB3RQAy8sgXvDan/NcgAb3q3w7R2AsjUz78WG6lNOrskcI1TIQQ7Em
	f7pIvJeUPSll04lphlyyDbRZb1a0Z8gmk5YJgS0I9LTqIGs7u9XCMJNMN7rZzCbql96Z5ICShYm
	RsrwXHb8ZuVzvxUwwfyTuCPzgswz6QRwpQEI77S7gqi0F6ofW/AdePti8b8u5YXy+d24yQNX6VJ
	OLJ+OU0hlbj1WY5b722UYclZ2bp8YE70zXpG78QPVVOBoQJ850xKIRZQ3DpFyZzPBMkt/z0A/cs
	A+y2X88HtL0DCLxWi3IEoNleBUQm5JGZKqdnORgG7/A5h6MbUmTe366e4dxfbybO9rLIoWPKSl8
	xJ58UL7JYdDDTVgwTNV+ax/vwadgFa0nSPM/lwoE0t3ZDzhpVU5jD1llf1dxjg879lIqxE3Mx01
	rBKQLlvIEejK85N4lWlLOP5fIVyPE4k/6KvRCG4GR5mgL0N15aTwTNdoGn29Ptrqkqck3aBY+hb
	1kGUKjyfHeIcnsTXkoeA9f9Q7PRhthbwVCQtwPRFdcaMRPyr36Qk3xnS3MzH7WO6AzN4EGMRx9N
	HNGAx4aFEfXhUB8h3P+qxh3rc15qqCiLF+GWH7sT7YDcMkS02F8Gw2AFMsOZF7a7WcH4Cga/1Xp
	AX9cXsUydAVRfasYHG2gALPPffX2dKtZa9sgIHNIpxBZNsJJTp3ZE7zVdbiKWCIfSqCEoOJ6LJi
	DWUPJtbl9G552UtxJOKoMAGm1tY2skUOqtvr10JfjO8nJ7z2OIi3oq/nH3gGeJj5wdVanFzJErP
	72nJNegst8=
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr476461475e9.11.1798782966627;
        Thu, 31 Dec 2026 21:56:06 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm736501655e9.2.2026.12.31.21.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:56:06 -0800 (PST)
Date: Fri, 1 Jan 2027 05:55:54 +0000
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/8] kho: expose handover status in sysfs
Message-ID: <azc_6tdYxOyTBCbz@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
 <6b646775-df2f-47ec-88cf-3531236fb8cb@redhat.com>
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
In-Reply-To: <6b646775-df2f-47ec-88cf-3531236fb8cb@redhat.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Mukesh,

Mukesh Pilaniya writes:
>__malformed__, so a truncated reg or a kexec from an older kernel that
>used linux,kho-scratch leaves the handover silently as none

Agreed on the malformed case, I'll fix that in v5. A kexec from v7.3 should
already read "failed" with v4 though, since it does pass linux,kho-fdt, no?

(I also just replied to Pasha about this in some more detail.)

Thanks for reviewing the series, and happy new year!

Chris
