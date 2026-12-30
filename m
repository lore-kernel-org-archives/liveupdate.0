Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798665647;
	b=dTg32+6puEjUZIXmDKeJNBl8BoBiKla+4a0BWxPS48h633/MI9o0rnJPzIlv9AF7V8kP
	 z0XLMz6PFAgDyiyiE52Y57XicqgP6pPUFh1FFM6RYC1qCzIJymtGuE+ZR8EjfJnfuXaDD
	 UK4xhl/nEkk8KFig5UoYlJlsubt6tiyXz9G6xFxNKXhb+yILpwEYo+kCIGP1Ak3e/1sMX
	 gtMKXfmprRtFoy1HvZbBaA/+9RUExwUUXpy63MAHemfiwn4WtGndglN8+iok31fL55w2L
	 JdbYo34lEn/a7yHIrpnrp2glMPTavGNdPlyNmMAfg9FHL+3xNC4lfW0Z2JUWu4pUDqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0KBGGteV0DZpcCluU68xieZBPOlRFKnuqQ55Zq55twQ=;
	b=JQd56cI+vePndaaac+XZs+6ABOQbNo3sVVBpWq31GXGqSrbeWp57Q8/IitJFdjOYAJIN
	 J+Yvd+j0mN10fAj4lS4U8Enxv/FEAm75/N9e0YMngMlkIVtoERzgOMKYPPJiIBaMz1+2B
	 mgpGiPLpdRdAcKE+bwfO6KLGwyP0JjahM9ZNmprWjND2TmBQnxyapJdJTQCCnxzg7IW5E
	 GKw3/NpiSbucZE8+YmSvrIYGxew2UILLnS1FpGJqqaQuo5m1S/DN5vU53CxN1SURgxMGs
	 H6K55zttwpLbNBgZ8qrCjrCRetLrlVH9KP5n2N44pvnU0LY3L+P1qvxhlMpyLn+xogg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7KEcEIe;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 701D1606A6A7
	for <liveupdate@lists.linux.dev>; Wed, 30 Dec 2026 21:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 701D1606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7KEcEIe
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f16c8604f0so1720157f8f.2
        for <liveupdate@lists.linux.dev>; Wed, 30 Dec 2026 13:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798665646; x=1799270446; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0KBGGteV0DZpcCluU68xieZBPOlRFKnuqQ55Zq55twQ=;
        b=l7KEcEIeSxbA5xfuPNLVI44k955rxvK4Rii/Nwhy8lNiUv8Baw2E36fv8N4HUvsMjF
         pggGxLShUCuJE7M7hju0kqhELTO27Lt6msl56/4d6JB+3DbP605YhY5+YpCD6efak2Gw
         g+IQ123e/GpGtFrsvMLOe1e7Ja1PqnHQ5d8GLj0otg/6Q/HxV7QoijahntGgIiB5mPgX
         yS5bD2jvD+DSQuAvH8w70opa0x3rPTihrEI5ETy7RUvMFAoZRtAdgpMaG3OieYQqD108
         915q+kF8Garo+6IOEQpFDE04/GOhj6xWFsnI3Y4bn6+jbrzMWH48IU0sxUS17rUhRkjV
         JgDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798665646; x=1799270446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0KBGGteV0DZpcCluU68xieZBPOlRFKnuqQ55Zq55twQ=;
        b=IAfI6evHitpSKx4BEZpMUPiFwcpFiYH84Ibt4AYu2aDZgPieA+FKAqPKhsDIad3YW8
         73t+/eJ/rlPKEvpu9Pw54Owxfb7sihUvJx5VSpGxhKBLugkiBHowZjJl6zUDcmNZhNJP
         4C4ke5LrxRFm0QBigtf597VcNhaCFhR4FSSWvLNf/rSg8oxTMjfo2WZuc7ysb5FZhsZ8
         1YvgKIMaT8zpGliLd9VjmCgGnPt3FCWkD2O+JB1xSGDu3+taj2bYDJOZ0n/708JS7gBX
         iG48TLruWQYbuU/Hxfsp+aHoSSzExKHr04KKJxs1qQJkq2m1wWSOEVeKpGLbIgfKyMm/
         lbHQ==
X-Forwarded-Encrypted: i=1; AL+hErFmj3hNtCfI9Ef+WfeuV5i3AuTyuGC7T6gxJ6NB/fjN3vY/2miSDjaAreA6Fk7z2fAf2KtpsNaGo+g9@lists.linux.dev
X-Gm-Message-State: AB4q+uGGEsL+VWGgIipAfAF7+jyfdsmvbY3LuJCqiBTOJPpmUJxRV5qV
	YmsiRV/lepcqBxZ6Ep9VOAgqfPOazOhRqmfydHsmHnK7yMlRv2nnvgwG
X-Gm-Gg: AZFdTZfw4MLz6jJ8NSaprj6L/PraNVtnZUPed1GsHR5Ovc03FPNgpGX/Lfm+6N+Hega
	QfFW+WI+U01bdB6uL30+qINukanGOAlAaru9KnKY8TMVyoa/UD7twqZey2p/52VEa8BQTsg6tDf
	78Ijoj8obMH06KGP2ShHV+GXKF0TWZIWYecc7Ee5lVc5RelvEU2/39dlDQ83whpiLKdz282pfOh
	8dGhhHi7apRpVVdYMMA7v4AKnSQSPjpixF49nyyUkEYDy5os9FuZJ5jyEXInYJcGYuF7pJZC+hj
	kPhWr4HfeUhRdQfZdKwJvUxGh9V27WdscsMgylYDU6E9lc3W65clpD1tqzOp7hY0gqJHUWPkn65
	ebGQRcgin2LENQGuhFulM71bYix5sFLDCMPEbi2qM6yiE2D3jB3YzXoBoHlhWGWe3wiMOgGjma8
	VZS2jAxD+z3IAvBT08Ph7XO5yIVnHw/Q2IPL+sEcWUdF/xy7Pxl3qMaxXkG9guUGaz2rtrc+49/
	PAH3aXFyWJmh5SeCUmlMqMwpd+eFVmcb1cxIQUmz/U1cR4cgvKikgqN9StTnvpQSD9mo/ff4ze3
	qX7qN2+fUtacE/MuaQpYMMWVK4ao91pg+6iKQDRFnpQLIgXnLyD+abA+QfL7WRIybAhGAuWyy0C
	CikO07+9vrT0LL4IkL5OZeZg02kFHwiWkkFs2QEhbdt6XEv/uxAyvhdSM43BBnnG5HWH/C8FbW3
	iIBpN/zBdhOI/sXT55vIQR
X-Received: by 2002:a05:600c:83c4:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bdcf8a0addmr400945485e9.18.1798665645684;
        Wed, 30 Dec 2026 13:20:45 -0800 (PST)
Received: from Developer ([216.234.217.192])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm908364795e9.6.2026.12.30.13.20.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:20:45 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: sashiko-reviews@lists.linux.dev,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	liveupdate@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-mm@kvack.org,
	Chen Pei <cp0613@linux.alibaba.com>,
	conor+dt@kernel.org
Subject: Re: [PATCH v2 1/2] kho: bump the compatible string for the bootmem rename
Date: Wed, 30 Dec 2026 23:20:37 +0200
Message-ID: <20261230212037.51135-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <sashiko-outbox-292966@kernel.org>
References: <20261229150506.1644-1-kazuruuni@gmail.com> <20261229150506.1644-2-kazuruuni@gmail.com> <sashiko-outbox-292966@kernel.org>
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 30, 2026 at 03:05:33PM +0000, sashiko-bot@kernel.org wrote:
> Does bumping KHO_FDT_COMPATIBLE to "kho-v5" break kexec handovers between
> v7.4 and v7.5 on all architectures, as well as v7.3 and v7.5 on x86_64?

Yes. The cover letter lists these cases with test results. Mike said in
the v1 thread that the rename should have changed the string [1].

> Backporting this via the Fixes tag would similarly break v7.4.0 <-> v7.4.y.

Also true, and the cover letter does not say it. Mike, Pratyush, should
this go to v7.4.y, or to mainline only? I can drop the Fixes tag if you
prefer.

[1] https://lore.kernel.org/all/ayesLWYsZz_OB3H1@kernel.org/

Thanks,
Seke
