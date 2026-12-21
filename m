Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865341;
	b=pjAsQCzWp8Cv2y/y8kguR5tM6bLlccqgk4NhmRDie1rqInCYZxCbuox+ek3TWF0jcdwB
	 NnGMygc419OZlE8rft5/MX8WCw5RB/S9F1qp2CqmCzaGQ2XIMSQ/TxnBxgD4uQxR/yovU
	 t9KovfYIhc6O36l+xfAdLrFp+dwP4piZtUhmj9ylQSozWRw5SqXi8KQPzbnGE1tcDFvW5
	 GlcQzMp8wChgmdOZE+kqM4wm/z/eHA2O/4B/4lhHDQibs3RkVUhWpMTc/8Mt944/G9uKk
	 opkQQNYS19ecQ/ra/4YeT8GdglpFFrKQ0kekO3VDov0hhQCOh0qP1c2NYCX5hMV567g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=9c2HiNddAqetaqsZMJRKcL4AdMZQWVHy0VYU0n0S808=;
	b=uw1wiHJDAqRDiVkyhCb/IwKDrxNzSPiemBhse/NXzRomA/uM4LtIfdtSH1qUv3FlSUhk
	 +s2HPSEVub2S+SZ77e0Q/gDWAHcg+XmwmzLjjKfAkl0M3Xc/J0KZKCLYNCga/z4XLCUVM
	 yIqeUgHjLDIRJq7pTi4s3pOF1psszstuLwH+EnfKkIdD8ICqjBmgAZrVjpie4Ex3c7pIW
	 WdAX6lIkCQdOUDZvArr5U2UWsAPYo2drWB8ELcQ0Uu88YTtEBVTT1hL5Ev+0odeXoeTsW
	 86di4Gd4O/r4Fz/kLHNIiKv5l7o9JfugncDkjAw3/DFAzGpsqUZa3SMsTgY2STKD2wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fwlfq3w1;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F072606A336
	for <liveupdate@lists.linux.dev>; Mon, 21 Dec 2026 15:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F072606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fwlfq3w1
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so419933f8f.2
        for <liveupdate@lists.linux.dev>; Mon, 21 Dec 2026 07:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797865340; x=1798470140; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9c2HiNddAqetaqsZMJRKcL4AdMZQWVHy0VYU0n0S808=;
        b=fwlfq3w1yDCVsJdZgmaQivzJgSykwhN0YBKUwpbd6n1Fc0Dm81czxy0XQU8emdIYm2
         zlRbt6fD06qtBKb2fl7DyPR5dC1Q3xNE+bFMwP4nokq4kGiTnu4yFXljPxXKwSqhzUAm
         eLWNxNmk2jKxZ2x/6ZU2crKMGFykTmyuOvVOc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865340; x=1798470140;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9c2HiNddAqetaqsZMJRKcL4AdMZQWVHy0VYU0n0S808=;
        b=vsWISYfQ+wqRSY/Bua37ftC6jo8ksOJ+g6Upl8sE9j+tQgBV2iLloz567zAOZ5kIyF
         1g+bacZbBiLike0WLq2CdP9n2aLY5vlg0LFpwxn1Q9kjJ1EHcVijqW+mD6Pod4b5Yfeq
         9vJxbw1J3P/98Ul82R5SNnxJg/ykGVxYhyp7y0pW6qmxP7O1GNe17G3RtYWv1IkgHSDL
         ld/thpEzoviyraJD9ImimQpBbYv+QnLT5EZybkcLA5f3Q9pAl4H1MbP4+tQDdK7Lvt41
         TXScfP0MRke3tSvomDftsXNWFfSNqDcwnO+hvOEvi2k/ftkBWQ5lYSawmttNrpOwxxeN
         xS9w==
X-Forwarded-Encrypted: i=1; AL+hErGuqjqTglVJfZ36RBlSaixxuddvgGTi7NLbau/Sst3GoMZ5B4tRwliwWfJbfZ7jU5HHZf9kcF/KuL8C@lists.linux.dev
X-Gm-Message-State: AB4q+uE94gZSu+7S1N87jT6W2htsa5TMtw0EVxhxKbPzbTUIh7zrBJ/H
	boGsfk/pGj+TBDJFcmIVBw+MvZ5j1yHBONOFSrGQJ0XKYzMuoDTGLxjioelKG9qLBkM=
X-Gm-Gg: AZFdTZd/JjNsXL/SAqp18AG6hy4QN/7tK81rd5BxRAg9WBPjrkz8Tn69J3v/xhACHOY
	LyG1PGKxtFu0D2A+5g5EgLqx19gvQtRwvK4g12FaprHWZ3oi+90miW8Yl+hpaRkGg+qbwFisx5g
	+xFcrNTs3atKLfg+3bcXWIoSXC2kXZ/mfXR+bCTuQY/oVFcIOGtsgV60LCWdOeFp6KlGkuidRJc
	xJ+e9yVCs1yXWkiDQOMwTVT5vbXMhjVHBHmys6a/r1tR/rZHYFG62AoPhi3B9CWD636ISSUvaNX
	+v9gsoVRSEPoBNlIgGC1DGl90sPSKkCRGl/WbxGz9FbuqRMUZ8wosJaZS5O0Id/g1/WXkG7C7lY
	S4gXvgfw1E9RkN4nJmkal6MizFniuKJODKscdgtJuo1gDvqkLI2/6diwkT+Q2VwmrRxh4HjM+U3
	XgYP3Mx1LrPfCBxzwEVeAdbSvR74Oc5VvmvNWqqpknzEYDKHPQYD9qdslfuJMPish0eKFFAVodT
	4sMmRZsSvGKShf2++s34IFOOdSerPkVWaHsJrYWnxMuy9O5Rerm/NZ7uzPnFdWaorJSisEB/3HD
	6DpYbrV91zCB7ygYiJ0+lPGTR8Zd50bdepT/fL1JypQ2HlTB03QWv4i4+l0150otFRvfQ7TO8sj
	3QR8IYedFmGu66sBImREnGw4XcNSGnpNhKHgYVRYaQAXsV2RRkBOVWn8G5M22LX4Bt9mgR5vGH7
	ST9mUeZikV35m5wDYrdLNoMW/u6Y1MUEJf1VVigNyNwSkVKUwO1/UBhZeEAg9j1QmbbTC1Rbirl
	AXBHaVS8g==
X-Received: by 2002:a05:6000:184b:b0:4ef:da14:d2a4 with SMTP id ffacd0b85a97d-4efda14d551mr5609080f8f.11.1797865339869;
        Mon, 21 Dec 2026 07:02:19 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f46147sm17848209f8f.11.2026.12.21.07.02.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:02:18 -0800 (PST)
Date: Mon, 21 Dec 2026 15:02:15 +0000
From: Chris Down <chris@chrisdown.name>
To: kernel test robot <lkp@intel.com>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, oe-kbuild-all@lists.linux.dev,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <ayk_dwokAfDX6Mvf@chrisdown.name>
References: <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
 <20261221121842.6RpCe6Ib-lkp@intel.com>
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
In-Reply-To: <20261221121842.6RpCe6Ib-lkp@intel.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

kernel test robot writes:
>   Documentation/ABI/testing/sysfs-kernel-liveupdate:10: ERROR: Unexpected indentation. [docutils]
>>> Documentation/ABI/testing/sysfs-kernel-liveupdate:10: WARNING: Block quote ends without a blank line; unexpected unindent. [docutils]

Whoops, the list in sysfs-kernel-kho from patch 5 also has the same
problem, so I'll fix both in v4.
