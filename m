Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966136;
	b=FZ41wXkXr8Dw2yfy8O6cBQYwcpFZfDWrVlyLcYVRqMTO/Hqm1xgYaa7dFSUjhN3e+wOw
	 n+xGlfY38punDGkbfWuE2Q+aMaf3aKRsdKbBxbzIg4WOivmlB5E2NvrtjTa0ENAiN3ciF
	 ws+l2RVM9GHCjWWtAw8ofrnKBWlnlyx0CKgUNFW/CGdpCC043OqekewsHb7Leoe1GP+vT
	 qgeyByhxl8E9pMKTPnxcs/McL7BTbWXOzEx9bVZX7BxXiKBh6IFlThOw11DTewMIXm9kY
	 rERuGNA1vf1xrpgnI0gBJmYBUG756ef8BbpvWvYxmAnG6piHpoBn0Ey6Ed8UVgOzvlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=v+0hyWtuK0ujsdT/knPgQsdsPE28zC1v+PVmuh2sg6g=;
	b=iUDE5LgjO+2o3VMwtgJe3fmtraRJCQfMj9c70mOW9bG59zjAhu+AGlZtpVwwZSIMPoJX
	 moXgnxih0P1dDB3j6qdk6qOcUlwhx+ngwSej+DvcJLlTCgNXIwHT4DnLy3y3v1wSilPzN
	 gclH5lG1Yxcewk+GR9Vz8E25+kxCMGtRQFU18QKFb53b5vgZus6dkqT4JuJa2sXWalHvO
	 hl/mSUSTAPGPnrktFiQ18vw8MIKFezIm+16BadFxrzyna1xRJW7TM3BhDc3ewNuseBuxT
	 NkQQmHw6pqhuKnZRkF9lx6+kaz7cwZ9ll2s2Si+C22e9wdxHh+v5J/ERYpwb5GRJc9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TUGTgOFa;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B32606A31A
	for <liveupdate@lists.linux.dev>; Tue, 22 Dec 2026 19:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TUGTgOFa
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efdb556955so573980f8f.3
        for <liveupdate@lists.linux.dev>; Tue, 22 Dec 2026 11:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966134; x=1798570934; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=v+0hyWtuK0ujsdT/knPgQsdsPE28zC1v+PVmuh2sg6g=;
        b=TUGTgOFamWujp8HkIdmA0twVzt/o6phIMc6pLEFTP6OuKjzEy4GTzTsnYXWDUvgch4
         EhWAW7FqGTDrFAuF9PstTMxRYAaM+1/m+IZyy0Wv/UYZYs9QQvUDPHw6U3z4z97u8/29
         HQELPqMK12PwDkXvM1mPiCMHAICNQarzHc8KI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966134; x=1798570934;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v+0hyWtuK0ujsdT/knPgQsdsPE28zC1v+PVmuh2sg6g=;
        b=uQz9UsGatgRwoSE6ML4uYVPH8anwMa3Em8UqxSvrIxlCccZ/lo3pTUYeVAqSHpY1Pv
         CNPG4aqTOeKzioMaKOuKf6+dMr3UolLQHIV4F5cU7PdC8Fl5mQojKLtR3pWFzqKHviwE
         nTMaW148ITrTt8rjhiSuianEWiRpk2s8aBp4fxueR5kr1J9/tr0bLotVgkKu5qu6xSsh
         p7tnQmz6jUY0ZW6LJjna4/OjDrH5ZcIESBNgUu1dhVfEEoq9lE6axcKAoOccT6nRxV8D
         caCGHbZGWUCEXKF5Ge/pAGSDuiQCYZRacV7v4xNkJaMbjmbAhlv33ZSj7UDLUQ1SFson
         HUXw==
X-Forwarded-Encrypted: i=1; AL+hErF5Sjxu0YF7otJ5WTgtnOsF6Hly+zWNXIi0jauBUiLh+v9q7X5Hc85jsIGPGQNrN737x0mVxD6fjP0d@lists.linux.dev
X-Gm-Message-State: AB4q+uF7CWagRA1ZE0qcYo90WJY4OirdHQ/hUzUf+m3qZm90PIMM5Dfi
	tw5cwHc4PqvCz8wqCtn1lfB8SJ1uJbyY+od/CfVQUzlLoFU1mh/onKg5QJaFdoDHNSU=
X-Gm-Gg: AZFdTZeepT1X60+jgg+ihgGp0RDOPFRxkc4fm735wkQahwv2emSv4UFq/WkIqPRDlqC
	JM2fujjIV5r6pBRZceke7ZafmE9jgpUb7lmN6WUsh0mH1EF8yD/aYAloCFVBPa4DZewv5NOEmt4
	xD9faX9UHGxCIxX1zs+chyczQ1V8lhKovTM13WU6MewxqVd8Enzh7JQ8AYbsqjd5M/sCOgwRj5u
	5PoOmw6tIzLOOoa7buGIefty809CyASQb0HzDeYn3eMAx+tTQ5iCeHM0WGK5MwQiJ+m7oh2T9Wq
	juv7s3mIFMUBNBrMXl7AMlJBRz4cqzX8OLqSdP7Dn4OBYyyDYS3CMEHNPyZ7rOmHW/qg6cHqpy8
	pZmMlEnPKeIK/J9WnoHFuZoueeecgVaXX6SonzwS4h5bPaUTyGXXbLFGNThaXn5AOULfKzKizQi
	OPxhvE6v4XsSAMSjmv+MLBu9MX/WPJRxJA0JGMCkgYq4hWKs64BcZFNCnno7uoXN8bsnD9VIjsd
	f8QRTSVxkxSgqjOSwJ2wpHIokrbWqUqNYPIMDTJYWbAL6NbeliSvqPJEYOLhoxCsk0u+bquuWS5
	YGQkymNSaLVcyH1slNgOElzNK0P7lgW5M5ptFnsosceLLVoJni7TAtSQJlT6GfS4kvrkB/EJDua
	Ds4pRdX8jHifvoGem5PXQJPtVAuxAdLD8q3xeIAM5ETUhEvBz9pNdSWcHCxWz/SidVHucj7CnOC
	3+PZJuk0T24Obx0+wPCdXCxe4VkQIQwt1sN7wW7CtAC/d3ZQVxLsJbDsbZ/MXkTSd9uyfMq7+s/
	WbVAF5/6ojv4g==
X-Received: by 2002:a5d:5f42:0:b0:4eb:4466:be3f with SMTP id ffacd0b85a97d-4f00e1d930amr5284094f8f.48.1797966133754;
        Tue, 22 Dec 2026 11:02:13 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm15842459f8f.6.2026.12.22.11.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:12 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:09 +0000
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
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <ayrJMW5Q2X0xQRRf@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
 <179788894483.2551658.2804947506470647308.b4-review@b4>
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
In-Reply-To: <179788894483.2551658.2804947506470647308.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>I think you want to make this a list to avoid thehtmldocs indentation errors:

Yeah, I'll fix that for v4. Thanks!

>CONFIG_LIVEUPDATE does not depend on or select CONFIG_SYSFS (and let's
>keep it this way). So, let's gate this with CONFIG_SYSFS

Will do (and for kho_sysfs.o as well).

>Nit: please also include <linux/errno.h> for -ENOMEM instead of relying
>on transitive includes.

Sounds good.

>Let's call this directly from luo_late_startup() instead of relying on
>the implicit ordering of late_initcalls for these functions. We do not
>know which one is called first.

Makes sense, I'll do that for v4.

Thanks!

Chris
