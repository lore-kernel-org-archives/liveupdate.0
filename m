Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535525;
	b=MI4v7Xi3JVCJmpWhdbmMeyYIZLc9+ngzrXFfovT7mE7d7DkIDgwUOuZ5+KHmdjAKDJLS
	 C49OkkiCD1a1g9Ps1p8YvyuATjXbsfRQ+5da/4nNxdS860Bj/CnI9KkMAv4rEsVplPMO2
	 Q3MsQQyUetRwf3JAPm0OtDIDibxjFYzZThuKvTObnKdjL1/y54KRoPIfpJgy0mL7tSxXY
	 JYRhDSpXgDObNGukpjvk1m4N2qQyJZ6//qnTDk3869BQ965IRZAhlbD0020Zhgvt+afKW
	 uUVxmwylocFCTJzXgmoTuaYujFJWdsx43wLbKXzy1MHrPmiNwFbZPnmdx8qw7ewRlTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aHdqA8GfKjEQeed3gMCI+ktZjS02GVoSooDKsso3ngM=;
	b=bi85ph/Ubuehbq5ZkumeZZRtW51mb8J3FDbaWNZEAwLdDXq3XydXuwzxFwWBBFSlbZ7e
	 xb+mXDNUasv3rW6YkH93AAgB6S8/1wopqpxFvWc93DvrKX5k5zxTwaWNFRicrM5URDvW5
	 JkOG8mWlxdAnPxVJDFPkXW8bqMNgh14fPZV8uTQZbFf/RPvaefBcdU/UnOECAU0CHpfNf
	 9c6P6jySVCYS/TuJPIKi0ZAnGy/FhAJLzkc/voEhh6HjZJQmAtKb4gzHdBOmfKiHZ8/wd
	 2TkzegYzYCUhKNXi6QNOoN2nyA4tY7lV/ufH2mBEIj+ozNvLj1NksU6cuuguaQ6mLWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QU8PUwhl;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D82606A68C
	for <liveupdate@lists.linux.dev>; Thu, 17 Dec 2026 19:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2D82606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QU8PUwhl
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f429e7f22eso6695ad.1
        for <liveupdate@lists.linux.dev>; Thu, 17 Dec 2026 11:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797535524; x=1798140324; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aHdqA8GfKjEQeed3gMCI+ktZjS02GVoSooDKsso3ngM=;
        b=QU8PUwhlw8Ga2mfevHhBPxZ5SVih4LNx6W/wjZ5AFKc/VCZfqNqCn/MuFH95FcrXjH
         ou4T98ge7TppHqYLxjtbFU/SKpiWNVj/+/+p2H6DkFrRTUgbQ47OHCKoKYMGE/6xfL7e
         rzX3/PAlZ/KMFaWWTt/rP17/tiTn09iXQUSqiTVhwgigL0dgrteVt8WO0EJ/27zmoI6y
         iCFoY7OMAv4ZcN37CJzI4//FESIUOVBcja8TZy7LcgoXjvCCDJHL/6OWUnqSm8GQ6uxY
         fhy5rGtREvu6wfvyeuAQMIbyZsinb5CDRUzkH3aFDLyIzJcrtHomW+LrvfVnRthWQjrG
         ps8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535524; x=1798140324;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aHdqA8GfKjEQeed3gMCI+ktZjS02GVoSooDKsso3ngM=;
        b=RELgI8j8Q8NR9xyaSd/idIleYmAyn+UlmYtDVuCLPRQKRkfenbekroRAaZ7U/39P7g
         C0Y0JqlulEw44griOCuxzaB9gGhQ+AglJNjMA0ejFTt+tHLiPctOwz0rnRGTitEVa/vs
         O9BaVbQwXBjPkBINibPgC34hwVsixFi4OfyH9y3VVZBP8GsYACBqv9rDZ4ULO1Hb2CUQ
         orSITX+1RaH3ZOxV66qkCQub6ARcputXKPy/V5BEHr5ZTePM7L3AvRvhbp+uvsXRczpw
         suo+wN7XFwArSJz8ksOQQuE/DhwsjWs0aFNTRnNs09gmG/qMUrEOOC6022F2umOctn3O
         /T9g==
X-Forwarded-Encrypted: i=1; AL+hErF9GRFQvzEm6yVRQPhk4oWvckS16Sx18lS9cbtfkd3WyklvhA6/VWji2qnGKJLplTaFi14sIMB+VBJX@lists.linux.dev
X-Gm-Message-State: AB4q+uHXwmNso76tuPCox1rZOWyNMXQnfdwr33dN37XPIazPrAmSmFbR
	Q/0rFaM1ci32p6mS+2Lhn1rhW5wSCsnkHp5vY/7aks7qNjyNpkOIqjmoqw6fuJ5TEQ==
X-Gm-Gg: AZFdTZdIGHOREnfuCM3K9OccyQA8HAr/A4RMYHfj3GN9Cy1vYdvWZbzodIl7REQPiZX
	9OTkjf4cyiPWbp0KXpe8PaD5MV4h5tQ4aeLF8zAEAlXsfD8tAb/6veJ5Y4FhXE7UFmLNk03OMch
	a/zZj90mUvGRY7OWzQdfFt6hjkLF1ymCZdUeA6u1QEAO8NObwbX5BMAjCC9DaQmyea0uhYpiPEa
	v9/nMIOM4JZyOwyxGyT7t9vkrnECDGRdcnVFEw9ldBHfau55heesLvI3gtvNFC6ks7uRKB8CruB
	Mo6rbTdosbGzpo5RKuUIOMLvxJryu5OM1smYBjibzJmebjLw1MFywmvpyV1DXhqmG+2jEE8YMKm
	uCHQc1+x76ZcFhGRaqFf+PF5X6dT9XJ8ImUGHeXxUVaupz1x4PNBqAX6n01PjMOMYSUhkKjU0sy
	cCyX+GPQF/qFqyPEKpXEgPdfxmwZw4WqByvuy4wDzeuAW5+a+OuGAGIrSymUVRoML0X9yAXl7Mp
	xh0huskvDdJp+F/WS65cYVGIH4esPoUR48cY8LbrxmEsuTOtS8qQLbf52e7YJssOQcDHThly1Jv
	/MRo6dMohMNMlO47cx44IA3vg/q359GuIf30Kr8vzV+T7u3Cjbxn1hHsqM/RdBJbRPfG2Dt1JOS
	7oczsfMoVQo2a
X-Received: by 2002:a17:903:19ec:b0:2f5:3ac7:deca with SMTP id d9443c01a7336-2f567620a46mr559555ad.13.1797535523556;
        Thu, 17 Dec 2026 11:25:23 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm6831275ad.22.2026.12.17.11.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:25:23 -0800 (PST)
Date: Thu, 17 Dec 2026 19:25:14 +0000
From: Pranjal Shrivastava <praan@google.com>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jordan Richards <jordanrichards@google.com>,
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>,
	Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 02/18] selftests/liveupdate: Exit with KSFT_SKIP when
 vmtest.sh skips a test
Message-ID: <ayQ3GvUiv0i6tGy4@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-3-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-3-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:21PM +0000, David Matlack wrote:
> Exit vmtest.sh with KSFT_SKIP when a test is skipped, so that
> run-vmtests.sh reports it as skipped rather than passed.
> 
> skip() exits with KSFT_SKIP, but the EXIT trap then calls
> ktap_finished(), which exits with KSFT_PASS since every planned test
> either passed or was skipped.
> 
> Fixes: 89dd1421c554 ("selftests/liveupdate: add end to end test infrastructure and scripts")
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
