Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966142;
	b=UmwaSUhKtjUNomlrPZbGatya7XTrfaTZvfokHmAoCjXZ4L4K1WBdgkSnjeDIbMe21oJo
	 M0T1cu+1koKa/U1kH/cuLfd4ZbNnNI/XOwVftXt0820Q/WSMJWAhbsipp4cc2Sz071Nal
	 4vAFPZZjbPwt8oEEAIU/aLe4CvQQUtRccWbUH4YEn68ADbdAOkgzCcsnW0h5GSxMBdEcp
	 hm/ANMinKarMY+nw6179+zzpms1dtOM+07LwRxKhvctxLEv8Kt9pLdqhhPEYVUOXocjyk
	 sy3nAfGGz052nwY1/HEHOqO/5LKQKBlNGCJaEkPDdK7lx2IQM163yzXYLsWJUklEVTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=ecnDPdo1F+q+CPKrpSQb/TSEa9lDjbNyktjJe1Ej3fo=;
	b=u4onIPhMI440PVWlBI0FLaVoj97WRpRQhnRnsIHrDuoTShpTpcaEwkriOU/5a58chhjl
	 evHQ8FT7Uz8+PJAwQZNp9/XHfGQPzmTXwZxpTv9/7j7CzZWQVh1mgltcBortorS9GujCJ
	 tYKofWRDEFlaDWrNwUyZ0mMlpBdwe6QW9HZNX+wRj1y1N/cHwfjUYvayXdYr9v3sAIann
	 sjzcJTHBlLwaWu9cV3U4DUqiE88HqI7L2JMuQJVI1YboWqlQkMSV6vTlPBq6AxPOwJ6Ml
	 20UxBY3+KHnEtZKS7rerUtr7zwvPToWY+6gYs80mw/u2IhRV2ohFW7U22yQh2rd8E+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ouIaH5LJ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE20F606A685
	for <liveupdate@lists.linux.dev>; Tue, 22 Dec 2026 19:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE20F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ouIaH5LJ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so8669415e9.1
        for <liveupdate@lists.linux.dev>; Tue, 22 Dec 2026 11:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966140; x=1798570940; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ecnDPdo1F+q+CPKrpSQb/TSEa9lDjbNyktjJe1Ej3fo=;
        b=ouIaH5LJ3ikyuGSY9ra9hZbcvCtjSAH/TOUF3X+yijFPGQa4DZVabF/We2js+GPILV
         PpFHwfvSP/oUhVkSLQD7OfbSw/coRTcnW4IFPWTLF+95lIZkND+e196tXFy5YQ/+4a4s
         CUDEOG36yQibql8zP+6kR/znK9sZsrO4Vy4lc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966140; x=1798570940;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecnDPdo1F+q+CPKrpSQb/TSEa9lDjbNyktjJe1Ej3fo=;
        b=W/ihVi7bewnY4V3EwXSKa7rutHgTy53BFiSkhX+U05VlRVlLpOEjb9jkMlNaB52Row
         uIH7Hzsj+JHOf10Ya3sYxuu+hcLxKfSM5jwriE6M7rqGQPcdcwQQvMeQs2GFnk7Gj41Q
         pwa6NvwXHcRmORXJSnK6o7/VEewsqVF5J4QoZFszRlyuXmh8e4/VvvrLEY1IwaOXSm5y
         6nEG5v1ELaZgqWnWktBM6YP9D80QChmZhRgaz/YNoAv45pEh9cP/Inoa4OK+iRu+RJ7z
         mYFdSkLjwv7+GIue87mnhDdvrgyug4V6vshf4YJ/jUrR1aw+D4yWF6SrLQlAJyGlCr1x
         4gew==
X-Forwarded-Encrypted: i=1; AL+hErEYCBT3/y6YA0uOHqlFNT4/Zvk3NWDvvNv9FimvdHKK/qBYH9iVVNpTp59vDcyeqlmRfS1GSyfL8Y92@lists.linux.dev
X-Gm-Message-State: AB4q+uHu7vcyxvAPn1tSRs/OD7NYtfM3dekYajGj7RmKUAAtyBMnCpYf
	99GVd2c8CFyc/f9k01+cIwLajwQyYYJk/0JvMHuPI3fnkSsvkxJr75XX8UTIddBdP1M=
X-Gm-Gg: AZFdTZc7DqbR66K2UKI6lEKCrGzC56UIehzzwvOWfkNKv/0qsnlGBEG5UOu7JTl5oBh
	ekybmnXSS69tdmFn/4cEPeKwuyc529ZkiGAJ1lM41fbj0bTtseZahiE6S/kpZZsH010auOZuKK9
	64bqECtvM1UOmh9UESntq+UHcWwurouA4U+4Q6oVrPAzA8krYJcJxVabIlybAeo3FCtsuk8u28u
	H0PPg+3MPyhnYcHx9uo/lVV9txzPpNJbdg0b3f2S1AkDMr6RlML8Z224RRlLvEng6/bOxEQj3rm
	53gV7dqk4JuKfhlpoVVCxb8JHmtffwHMPJ5mvpHCUtRfyp8gceRiaR0Wfqe2/9ND67jCBVqp3v+
	JPpje4Rs0VRbRqvZBfDG41bBhtMjNss4QbzCn8Z2NTUdhXqDz+rjAerqlWKB4X5N5FDQcuIoal+
	C8s89Uaeo26TKvHLv12jgtEZe+I0sq1kJayWoPBA8qleLCLhZPdcjY50NoD/9AMgH+44OrlOW6n
	VCO99iHIe1fnF/8aAgdRv88ftj9QaGrqZrkEvx/7aC6G6iuIttEG6MiX6tBDYJwuTqXgR9sq4CF
	1GUEbf9tl/czhJdZDxEKQQ2wxqv/l5vXgj1/eE0H3UToJCUZTXVH9kWOaaw4JOWO6uOZ6N3FyYP
	+mp3bYBBiFE9JT72W2cJ2fKIZBLDJkNTccA9Z2dPWMrNQQ1e54YQXY8KTpbCa/qVQm+dt/HfYB6
	+xjJM3kMRY7VCDRCN4DoR4zlUgNBcs5u2FSYVEbhE9Eb+1JqqI4Ij6whO6IT4Yz6XUWVhDkvee8
	II6HCw+qEdh
X-Received: by 2002:a05:600c:8709:b0:4bd:cf90:1525 with SMTP id 5b1f17b1804b1-4bdcf9018eamr58192185e9.13.1797966140419;
        Tue, 22 Dec 2026 11:02:20 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm21550164f8f.38.2026.12.22.11.02.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:19 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:17 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/8] kho: expose handover status in sysfs
Message-ID: <ayrJOT_-Dg1dhoeH@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <de00cdeb8932174206b803cdffffc7f0ca536696.1797802756.git.chris@chrisdown.name>
 <179788894484.2551658.13591868302091065676.b4-review@b4>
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
In-Reply-To: <179788894484.2551658.13591868302091065676.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>Sounds like we are spilling some implementation details, perhaps:

Thanks! That certainly reads better.

>We also have: early_init_dt_check_kho() and add_kho() that can fail and
>leave state as "none", we should add a helper to set failed states there
>as well.

Good catch, I missed those. I'll add a helper for them in v4.

>I would call from kho_init().

Sounds good, I guess then it will nevertheless have to go before the
kho_enable check, since kho/incoming/ should still report the handover when
this kernel has KHO disabled, but that should work fine.

Thanks!

Chris
