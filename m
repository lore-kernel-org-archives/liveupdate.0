Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802882;
	b=OqSaTwBFOk47soxRLCsl/fx6O6dM32hKMP5QY/yrVYysSFnjoskU43KwED6L7erf0d82
	 SxechSyRRITMj+pXLZoXyMpMpW8Ib4tzx1vQo8FxLD+48GO983qY2F3l7OLBWwIcRR5rn
	 mL3qzhPQVqFquez1KdthNIHtiK07sOq8bVBNTQGqfrKvj6B9oCwUvdnagY5Z/vOWhn7wF
	 xZfeWDaLFgTVV7m7hcgEO3fcq5bPWpE0uNuZo91x6ISBqiVAjjYUvJ1L+Dhk7oxuJrOTK
	 aJfm8jCHyjNt1v4cnnAH0W6dE36fJlaSQ43ySB4a1fQULECZG+mycTiRvhLaCORhhIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=jIbWpSLR4ep4fRwypC45aq/azBvOhoMeK2Dthjo3ios=;
	b=dH2K2wYnv0NcoGbE6XZUY6bHXZMSoMXNqUXyErq5RlMQquGm9DB8Td11v30EJZHVO40q
	 uz2WsEXGT0weHi8l1TrKu+EursSQ7qB/kHv2i9Q156bOfsJrNfostxlMB38ulXwlRKI20
	 tiR1pyyE/lYVpPjKpeHH4LoRUKm8DUDCAQkzjhm1/TUHl+TIhAAiTwL63EksWbg2q2xX4
	 i4rssQdbcNmU+n72Bkehf+8lJnXzAzhIQnWTuutkUS4Yadz+TR67+k++PDN1jPcHtAa+p
	 OM88mIx7e+JBATgj1GswMPLBBkB6k3inrso01gSeI6isbj/rtZWWN52NnCDAgXB8bFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AQQIc3hc;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7962606A681
	for <liveupdate@lists.linux.dev>; Sun, 20 Dec 2026 21:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7962606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AQQIc3hc
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so438882f8f.2
        for <liveupdate@lists.linux.dev>; Sun, 20 Dec 2026 13:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802880; x=1798407680; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jIbWpSLR4ep4fRwypC45aq/azBvOhoMeK2Dthjo3ios=;
        b=AQQIc3hc4+C0MkcKO7lLJSw0/4UuaYXSzGDblxadxjTcMtSTMi3/jTD9eR4OPIkpWc
         0qMY8YSoVUw8pycur4utW47GFWnQmL3q4F2d9NU7ej0btB3WL0BILQhzETllAGtmtyJs
         PP+80RCBX2SjtuMw0pvPcfAexQXPaeP4ltGlc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802880; x=1798407680;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIbWpSLR4ep4fRwypC45aq/azBvOhoMeK2Dthjo3ios=;
        b=EVuDeGSOPZ823tFUQho4I1MqFTfo9LDvp6cimEhOt1e9Ah/aAT6Z9AWN98T2sg9y+C
         Ors/rvG2ZHe/0JhjsNajp9J9LnOntfTLMOZTHuVPbzEnyHUbdpQefj1DakApIkv5HGFL
         rWKwKqelGc1aC9KGv6MtFsLVpkLHbsvGXG2q3+mH9QpzR2IBOPc+5WEqGCKoxKsTAfTR
         eesuaAhDWXE2ROf0Yf7Ksp8aJswuwH5HdftDK/bIs9ACPq1HLO8vN8llOKreOzxS8fOE
         Am7r1B41uIXnSkueoeFDMfhukR5DZFGbsDJHl85nuE2Vz0dIqmc9dQ3sZaCE303E1+KA
         4oXw==
X-Forwarded-Encrypted: i=1; AL+hErF2CeKcTU9ninEtcfPlEOQ622cH2WZJUS4duPrVPf8s7DJ+GMMct/+gN+q14Eq7IWh3+lmP0EJ4jmee@lists.linux.dev
X-Gm-Message-State: AB4q+uGVqctPRSCpHsDv4yjl88Ou50eK8kMssi9UwcsXN6AzJZ/21p0c
	IzIyQQ6iRU/oqQ8zFNqcR4WwHwQ6G7nYjxKNfuHTgg53ies1u+Jo6ihFvfBlhTd7HCc=
X-Gm-Gg: AZFdTZegj209U9iOn6fW6SzBZYvqUb8BAKttx3dHQrDAXmJRbRlQ4q9uWYN8bRqWcz+
	Un4g4z4jF6WoQDWh6zEtxTlyg3m+n/o7uXz3W/d5PyNfQnnyBdi3vH7MJWcC25f/ZnIlwXhftjl
	J9iWUxilIyD+44ptQVHOMYN5oWtuAjXxhzRCus2StUxW5+2mXba3NLKPEmrIZzl4zRM6OHc0Ywe
	XkOaHb9jUcFIzVHso5LIS9QMFsbvgXV2itMqBt2x1IuC74eA9uLjuO11NOmGd1MzQmHm/xNslu8
	aaKjfUvskB9jZH2p3CNWudmeK72ZiwVFWG9Uen6pEJkJwDHk8S3g/XezdreF1QIIad/20XVO9P1
	Im4k9Q3nc7uIcniLANlsMf0t5RwU4NQCyGwjUK0auPomsj8E5SrH64ehOqbP2QrcbQrVJN1TPir
	vP+AwZIQUiDEtcyqYSS1vHYX8fSwn7yHNzNIe8RKaijt+OJ74AHH3VWPhqcZp54Ps6Ww3Qs3f+D
	R0LVP1faMJMYMC7/NU1cgvN0NUU6iW2cIQNajUvMuys+qPv/fElKTUenF/rsQdv0HwnqUM1nU8+
	dgkAnRhuHLG75nUD6CM8bXvFsTkk7nNHXD015/AgqFq+mTE1/nnuMqLBEf9tkYFaHwRVWaZOJIG
	bmyShwtBjij6XrbY1O2mRiNLNRtUE3f+4F+pewF8a74xzZB1Cw+Fwp10wg4RO9BJoeLZRQM7C2h
	5x8nHx7toX9XP1S4XtXPLsQdbILEl5iN2ahNXezJrOjRuLBQs5JVOHMl0kDAoBKx/NatNhJeRpi
	cz50yL2ypaHDoLVjCwa3mXCdE6r5FuCl8l8YP/AdcM=
X-Received: by 2002:a05:6000:1842:b0:4e4:4cac:421e with SMTP id ffacd0b85a97d-4eef7293e85mr8905828f8f.46.1797802880201;
        Sun, 20 Dec 2026 13:41:20 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm4709020f8f.37.2026.12.20.13.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:18 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:16 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v3 1/8] kho: reclaim the metadata page left reserved after
 kexec
Message-ID: <305c0baf2b275db438dd4193136b03b3863094e2.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1797802756.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

After a KHO kexec, the new kernel keeps the page holding the previous
kernel's kexec metadata reserved for as long as it runs. It only needs
the page once, since kho_in_kexec_metadata() copies the previous release
and the kexec count out of it at boot, and nothing reads it again.

Free it with kho_restore_free() once copying is complete.

Tested-by: Breno Leitao <leitao@debian.org>
Reviewed-by: Pasha Tatashin <pasha.tatashin@soleen.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 055e0fa3e604..22e4d11052cc 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1826,6 +1826,8 @@ static void __init kho_in_kexec_metadata(void)
 
 	pr_info("exec from: %s (count %u)\n",
 		kho_in.previous_release, kho_in.kexec_count);
+
+	kho_restore_free(metadata);
 }
 
 /*
-- 
2.56.1

