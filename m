Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798225700;
	b=gaIz4uCzNopuEvK/x+x6UykVcok9kVCjDpPjnv7eQSxrXVMNe5hB/mr0tEXoPLqMhXfj
	 j19qWWy2KUozx5YVHq+QtEpVUyJECASpPwVqTJxccp1D1yrNsXdOo8SsmR5nWCUHj9/Ln
	 XFMC+UT8wKRC/BZtFOoJgEIpVDX2cv9s+K5skIAwpbgtTn78GP1D9BqjPbNPeJPHOhsO2
	 Jc/lk16y+ex+Rbe5f+RYnegj3kh7gdW2wV2/eh5dnruZ98FIn+jvXIJjnND+E85qLFvBb
	 9FqB+g4geB78DIH7nhgXui5TktElNDmOJItid+RxSRgelS3kENFTiiKjk6OUWWUNy+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798225700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=OifBIpSnI18b6xHCVc92+CZeDK7sQbsxS6mVQWjVxxk=;
	b=XWZRfKSvRNxqDiguNqFC7DlhoA19FIUoRIyrwFdZI+0+VpOPXENzjoh5S7P23hZ/o0+6
	 kKtIwtwxpnjKWqpx6GA9fHX/5dzpk/Xq0RcuMObcFb29lgYfDhVYD9LAvlf9BMQp5fmOj
	 zDd/5dKJ7baHF1Zjqf+6gDZNejyn51FFP+5JJVByBRuM9o0i8cIA70iPJdmqg0H1U6ueu
	 +avouPM6ZmFJbzG8mjl7CzgcAyKGtZlo1NaN925fefhS92179ErhD8rnlBZt3NSFZgMnb
	 nHnH8AU73oMMxRPESnpfFxSp4Uxp1ii6a2RfOBIZ5NwyUMYhkFntQ6FXINvtwPP1nLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sBLugA96;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C20606A333
	for <liveupdate@lists.linux.dev>; Fri, 25 Dec 2026 19:08:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C20606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sBLugA96
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-49d05d51553so26239445e9.2
        for <liveupdate@lists.linux.dev>; Fri, 25 Dec 2026 11:08:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798225698; x=1798830498; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OifBIpSnI18b6xHCVc92+CZeDK7sQbsxS6mVQWjVxxk=;
        b=sBLugA966iRfZcB18jSZgNvOlls2/StlbARZBIY/Y0NHtyCvGvBqbVQGr6EN8zc6Vr
         HLmXW4vWWgGj28kjQs4SXvtPQoFtxdwNqC4I58u9PDHE2WPMKxdXzOnNCvXKGS562lCn
         pX5ZgLRXm3IukYZhyJHnkPdiq6IQVHmMRGI/I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798225698; x=1798830498;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OifBIpSnI18b6xHCVc92+CZeDK7sQbsxS6mVQWjVxxk=;
        b=yoAt4zuBq4XR/qB0tAqAUr6jUu1rAwgyN08Aa38/PXVY2zdPvTXx0X7dcxS6Nvho4z
         gTO6+VOt74iXOpF0yBAC5Hem+py9qJT6a89gIjsI7eudfl/XxTH18k/EA4JlM8x6PQSP
         1eQFd7dCod+OITpH0SHyWW1zCB9GZyvZxT4Gj3E6vGKHt0CsQbxntoDJVw3g9tB8HV6c
         KlyJrHW8Ho2yD0vTrp00qIuK8AQNoheNdmFtyl8wSVz5HfOtryoREmdo11P8XHP93ccq
         a4k/hwrgDHkdf9MlVD5L+0jifR+r+sRoB4egQw8CPAgY8B4bdXc/S66BVhTHLanBJuoX
         zd7A==
X-Forwarded-Encrypted: i=1; AL+hErFKpIRR+GX/z8fwEYFqwfxM/ulGzFpT02MOQVP9jRzFxQoSggqkeWhVNZKmaccYgYqX2YiG5V04xVuf@lists.linux.dev
X-Gm-Message-State: AB4q+uEg+LYqVw0INvyGXEF/3gJGtDFrCCDk5DPEMBTmGF6bXWYUBbCR
	4dLyVJpx4/BbEmqKR7U9FpH7kACxt3cVhAbuNVv+DSD8HVL6PMMZBzXYm6+9a4WGX4Q4bmFWyZz
	i8G6pEv8=
X-Gm-Gg: AZFdTZcLm9CC5tbCPkBd5a1WcnQ3SOqRQIiVoOW9YSGUr/xQJ0QbnsxItJK33zCn8HW
	AmwamxpQgT7rvmWzxJacN8vpUc4k50XY2VX1wSnveMs2mTJNTQTT5+2eSYPQQq9dzXn6B5V5kJ2
	ptDqa9CahsDxyPlrvjLL9lTMPQeZZIO6n/R913v5iq+q1h/DubDV7ZxTrqGMSXj73ATFxw19N1O
	jDmA5A2/CoVxRM5FAU2nHw/xOJrDHUA1kTUsfQrVQKFdPwmUQDgUkznYxn+86EzNzE026iiQclz
	qv1mATpdFMnEucKPCDtPT5r5RXHth1goard0y5IKO/nMQmBiAM5URZfT/2HteZ/4slVVwvUWeYT
	ozLntdO62lSZYBXNuJWQ5R/0W9LR3QlFC+5GEZq9bIssevKvJEIePwcDRK3hHt+4Ue6PV7jKH52
	M9muGLVrnq4Bwvoidtr2O/+ioprP3DII8l+zNdoR9yk+2ops/3W/uG9u3beMotckdLHBDwjObWC
	zWEg7s7vrPpXgiwofmHev1By8c6DdioZ8t6QpZ/bSzbv/O1CLMNRsGD1wo2P8/j0ZfpQe+IkC1h
	2NL24VYB2UpzW+cveW7s8UJ5wDfMjSZrQYKmT68XOk+rgRf3QqOY4tjF5ZxvBa5rqyKSagc+BKw
	YQEp7qPwihBWrnhzXzqHPZdkCiviPSXt5Fhui4spCbK+vvy+itqTFIs1Fd1bVbCwIktL6XXGR7E
	nG9tvhhU0QEalY+7GD01ZnsTL5xp3uKg3umBZb6q62IHtNNR/pWge1SrrL7gj44/JRFYq/NAUno
	jdIdc52
X-Received: by 2002:a05:600c:3e0b:b0:4bd:ca55:7194 with SMTP id 5b1f17b1804b1-4bdcf8e81ecmr209899195e9.33.1798225698619;
        Fri, 25 Dec 2026 11:08:18 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a372csm19653121f8f.16.2026.12.25.11.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:08:17 -0800 (PST)
Date: Fri, 25 Dec 2026 19:08:15 +0000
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
Subject: Re: [PATCH v1 3/7] x86/boot: skip huge page arguments without a value
Message-ID: <ay6_H5DMDhe04pJ5@chrisdown.name>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-4-tatashin@kernel.org>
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
In-Reply-To: <20261224202839.438231-4-tatashin@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>-		} else if (IS_ENABLED(CONFIG_X86_64) && strstr(param, "hugepages")) {
>+		} else if (IS_ENABLED(CONFIG_X86_64) && val && strstr(param, "hugepages")) {
> 			parse_gb_huge_pages(param, val);
> 		} else if (!strcmp(param, "mem")) {
> 			char *p = val;

"mem" has the same problem just below since we then call strcmp(p,
"nopentium") with p as NULL.

Please could you skip that one too?

With that fixed:

Reviewed-by: Chris Down <chris@chrisdown.name>

Chris
