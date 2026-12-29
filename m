Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552298;
	b=2oo85N2FvGqmJ7J/t3idsA0eJ/VOUBoeu7I0lwSoT4ZuCRF9a28vBxQrsbOvZIJHhlAQ
	 F4jP8XMnBWtHXduG9A9eo350iTRRhwaLT3fm/pBtWtRJUauQkTXFJWSFXjfS1wgp7+v99
	 rlJ08bnfsNslS+cXcbMaWpS6yYKUg3Taa8SNogK82AGDH1Eq1LwZ5oCL+Z9peKphRzweT
	 kTEKuerlhTxlGkBxXRSzd+eXwFj0V/ycE6JxP8saOd9xgr1vipIk4NxtH/0xlVclNhcGy
	 JoOYhJuidTTmZzey8xNTZUP8QeAfPGBHaJ7WezJ1Ak6XMfy9NnjNqnMTiaLYfP/t9rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=il/ffDdfu14D8zkMrh+sKgaveYo80BGkJo4jaVCKX+Y=;
	b=Xqz4wE/wOG9joIFnoj0NjdrbcKrI4sjpvy5Uz+JBWCDaPpxJ9QtWJFtTpoeXaiyXcykK
	 s5OKOD6+JWx7gUUjm+bbPkJfeVR4Ze/0SFnEB2qQQN4cEgilsKdwdm8GAwSlv1BBSLE0G
	 L0Z9yGOzrn+FQBGB6XKcidvwjmauPhOH6azrPWICW/Bar1E70/rssCdUJ+68l9O9doLsq
	 QSa7JDn4mV3RcDWMR6Qt/Djs9c528T8whaoStMfRaqoTLUhh3+eWdHRNMDx9/FzVbj1Pi
	 +MQt0plNeR2GMT8LS9s5dB7stG2RILvsYFziDDFf08KZ+yy5X6E1//W9+n1nSvXMhwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GIFYMWQe;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6617B606A335
	for <liveupdate@lists.linux.dev>; Tue, 29 Dec 2026 13:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6617B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GIFYMWQe
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efdb556955so3398780f8f.3
        for <liveupdate@lists.linux.dev>; Tue, 29 Dec 2026 05:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798552297; x=1799157097; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=il/ffDdfu14D8zkMrh+sKgaveYo80BGkJo4jaVCKX+Y=;
        b=GIFYMWQe1mCevb/otF/VMAoWhAwiiwaEI6p64t5dT0jO6/yEEJy6Y4IBi2RpqBmJGk
         5cuCCbVxhw+oaqruAdF3yJd5zWHKyfALUhMbpx8qqLibwmj4n2VB8kb9rpf47Da9cVgn
         RpwqJddELs51YwzuQPKpnG7xtYSEDV2Eaa+Rk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552297; x=1799157097;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=il/ffDdfu14D8zkMrh+sKgaveYo80BGkJo4jaVCKX+Y=;
        b=ELUUxAl5ShS/f8z0DtRYZQXrnZRrPli0HTFrYYaZ+VQuIz+891BW5r1aq/5b4zmZ6b
         3zlvwQ0W2T/p9T7333w5FvGw4G/Ulev4OVhNP9qpKHiaeYodPmHJdx4jg59AVew7qDxV
         X5ZNpuPBZBuMod/Tg5HbiNmwiBFsVBzS36lcGOjJNNXj/wtclbchC3KwNoOX7XIYb67G
         8QvFLEqdqEUaEnbWdPsiDUuz71AjyxA604fuOVwUPOiQxOpwOYtvPKNdgbO1SD5nmrp3
         W0qWEv0VgUR6yxBXbVT+BrRufScy2r813w2pfhXfkSGlMJrrUoe4vpNGPQwpNLSquPHE
         bV6g==
X-Forwarded-Encrypted: i=1; AL+hErHtmtqmTIPV6JpQxsCMEYowk8q6kRpZAzJjgS8RS3nQIKGEJlV8q92Fo5Vu1BOmptp3nEoybC7+jyEI@lists.linux.dev
X-Gm-Message-State: AB4q+uFZqCokP22bW0/7FWDGVNiebWU88L8Q+nAe3Dr5Cw6s1OebyuVW
	bxxSHXfvVvVTMyrkPkPJ4BvIqyhgCTbxvToX1TjKwDCUF8BXS8fOYGC0Rpn8UiQtmHk=
X-Gm-Gg: AZFdTZfPLsmHFrm618/8wUaodjETrZtzOxTAcjh1Sbk4+bNmZ41TtPtKGfIcQ2VFNlH
	J1m5G0PpeMSKyTk/4ZdAKvwrty0gagNjqL4JAHU0i09PGeXdJGg8u3wsC5MZw/IqViJ5JC7YjBm
	9zDiUrZ6nZuDUeNxTFspARlVGOMjfLPgzN98GH077exQ85QPWvsWx8dhcx7+vGcQFqXk4j0CcxW
	k5Ye/pK4OWUrBWa1NORrVqgT1XjacJQ2nq0ib2PIH+Ve4HusdYPDhlR3zVK+j8+daLEkTHG0e9H
	4AzNNZQsgRO07FDX+HrnVOlxb8olF4VtX3ZwTOEVcab8v5dQa8q4LP6A5//YaTH77DhzM3wSJhL
	Z5zPcAg4YalhZg/9maUI4nmUXQSFIpR/Ym/ECbu6vH4YoeAPPBD243NPLwfPcmlFy4/Fi5w/Pjk
	3DRUko9YRIpdalTs6Q+fYzIvdDjkUITNu/f3RiM9wdNU/E1CLP8z6XG6xjQwMVOs5jLDSnwkoT+
	YsGMsS0JGPA8uo+jCZTycLOr7L8RLTneuCISwZbkjQQqSbm/6eQlQaKF4WghO+gXZCN/i2m7I3A
	TZvNDqPVaQ5tUHFtPf6OW+CEC0BpVnwHcBsgjT8hnZ+UTLa5b/jOJp7NP+zHM/UOGm8q3B5GqeL
	W5e7yiDX6Sv4fKyBjoJbT53P2D4I2AsT60Wo+wDWcPsyoDMYb4fTvrCM0hS/SrULiiOGiYGg1m5
	tcwcnqUnqNtsRkz5GU7qB9PxArqihJhOR6/6i5mTAcuSt8/HOv6pft48RJO/+3p1xNrk92qlTrV
	OczzksFaC68sQHHXAly2U7ytyOcHrw=
X-Received: by 2002:a05:600c:620b:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bdcf8bfb23mr387484295e9.13.1798552296737;
        Tue, 29 Dec 2026 05:51:36 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm660361385e9.12.2026.12.29.05.51.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:51:36 -0800 (PST)
Date: Tue, 29 Dec 2026 13:51:29 +0000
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
Message-ID: <azO64S3OI-mnSjC0@chrisdown.name>
References: <ay7Bb6ZNOx8ZN1ji@chrisdown.name>
 <20261228153516.79775-1-ddinoiu@amazon.de>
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
In-Reply-To: <20261228153516.79775-1-ddinoiu@amazon.de>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Damian,

Damian Dinoiu writes:
>pads. Could you please give it another try with either
>-mbranch-protection=bti or CONFIG_ARM64_BTI_KERNEL disabled?

Yes, that works. Please could you use that in the next version? We enable
ARM64_BTI_KERNEL by default if the linker supports it so you're gonna need
it.

>The next kernel does tell them apart by the capabilities in the mailbox:
>it releases only a CPU that waits in its park loop with CAP_COOP.

That's not really correct. Every CPU gets CAP_COOP when it enters the park
loop, so that only says that the CPU can be released, but there's no
information about whether userspace wants it to be.

>I would still prefer to keep cooperative kexec as a release mechanism.

I would say that CPUs stay need to parked unless userspace asks for them to
be released.

I also would suggest syncing up (maybe you did already) with Pasha on his
liveupdate_cpu_preserve_arg plans.

Thanks,

Chris
