Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131005;
	b=MSYt1C5o/StHy0kVix74X2CGYDuOXpfDUaIMbOJgEnOsA83SVdpJSSAoRnzeI7pcc6BM
	 mw7FEvtMbjXETdLu0O9so+f2oToKjwoplu1iOgH1cCKx9U46Fer3KXF5/OdWz10+uUjZo
	 w2BnhN1AVcHVueNCSfC0Uh/ttLMk1MTPsvCysa2KGV1pzTyPXdz4EqQVrvHXXB7geAnys
	 oUGEZIIJ5s8djol+f0IPIPRJfzHR6Uaq4TpjDEMBVW6MsY9fUlpVxttEbr/B+6g5VlZKi
	 iBi/+KZyf48fKnVZosnCT8J1X+7VRC060Zbu5Vnd+RJFuLCoMm2t5g++0deNvV1aUfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=LmhoNFehrsoOn9rr461BINkz0qKY0IJ44OTj9Q8LuHQ=;
	b=c6P7xbQIUTToWwWKIQkooNpLwaM/n+CMWjnL9nrGxInxQcv/lIDIAjCzPE2TJlPAMg6w
	 k2ONu1LODMFQCwo3rteUKl5R+OqZ5vcs/EoiCemMuEGgMu/pjcwil/836SCQNziMFu3nR
	 nLFCwARg8qTO1Fe7ZVHdf3GG9clACzpYPcnLjbJJAQN6XlMV99UYOgKLEnZlpcb12u5t2
	 WQlfUajz6nsx2Dce+ENmG820q3gcaTvX2jAH5pd97s69KG2wunFjQfu4ZrwMGafWI3Eoq
	 NNEE1WL5ri2rE1/VswhmP5j5zp65bTxT+xieKNIApWNNCqfsOBoEgs5zfrO0QZ0etlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Z5oujbfw;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE647606A321
	for <liveupdate@lists.linux.dev>; Thu, 24 Dec 2026 16:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE647606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Z5oujbfw
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so20608695e9.3
        for <liveupdate@lists.linux.dev>; Thu, 24 Dec 2026 08:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798131003; x=1798735803; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LmhoNFehrsoOn9rr461BINkz0qKY0IJ44OTj9Q8LuHQ=;
        b=Z5oujbfwNmIdm6t6e3/oxctgCeY1gJTGj6gWzZd191o1pUbYgKYcLh5wq0FIHNZkf9
         tsFmj91jiOP8+QBOMU3hVqhqYdB2S8yk2zvSDfkCLweAtUiUBqXCibvs3mE1BVs6o2xq
         PTrI7ifPX+bZYPYcvXotuaFnk86hDEjEUni+Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798131003; x=1798735803;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LmhoNFehrsoOn9rr461BINkz0qKY0IJ44OTj9Q8LuHQ=;
        b=mKD2+M9i5NbPsjEMtfZ9/t+401mLuL1h5TjqdEufJfOBH+lokoQrSPomZkNwSzQuCw
         5fApA7wvh5hpgPz38JLss4Jkx4M1YI6dpFwCn/ApYJS47MaSrAWdQTCy5vAlh5vq0x84
         j65sMlEZo/DOwWpRaOIDKb41CQL5B9wRDjJbZvOEL/Y9G+7yPQA5TnDBULaElUBlcYAC
         YnhhmnC4l8AAzg0T/83IpFs6vU53sWepp3BvuwXYqLNuQrsplmbUa3UYXTJHTPTrbnqh
         3qfnnZeIZGFfyHUUrzU38L0eAOK/UyESRnrCuYoKZ1uKqtZJgqmS3vYBfjR0j7wL2KmN
         Tv3g==
X-Forwarded-Encrypted: i=1; AL+hErG1rONZqN/xIlSO5kxEpxBgW1SwWrk9DUninVbFXv9bqHj5g2/7OLg2vB/nhFwIc0xsJ3dD+TEkWH3V@lists.linux.dev
X-Gm-Message-State: AB4q+uHLPNr2T/iriK0rAtg+4jNMf8tClSBLhOWeAVRtef5MreE1r6br
	ORrYIEa2av5d35B0+uwdKEeXjUPOLMHhvh6cqxekyeozqdm5mthGylIOaMG1vfhOxAM=
X-Gm-Gg: AZFdTZfaTJThYvIpTUJ/2azbZmJFUvNf/Ur6nz2vkTsYhOrblVZK079ghoYRLQ3/vW1
	PXXUPFC9j5J/f+dG81izyUnLhZBf5UFLsEjtLGmNbRysA5MpsFQDsv1TFwQatAHsLTl2NqMT6Em
	+r7qfjgiAMaUtjkPg2k/NJF4sDFCx15QgsI7+E2it7+39w4qcpa44w5Yn2YlIDwGTcp6RAp1NNc
	xH9MbdjdniBlwI5+4WqqHhJFgoLdDh0Jecrd4aeY7vgvoGY90y0cEWYRoG3/LRmrsoGVE4Pocn8
	maCH4bSQ61sw7Kh3kcD11HY5hbW6oIu41OEWcveg3uNDGHlO7FED0NHfHjqbxGaHWDUr/r6XEAi
	OxasvIxQCQJAawcowDm0USICxi6TmY70DkerqVZUGCA3dDjMFgIPtU69HlMgYgFmt+o3a9EkG4I
	alQtPt2T3a+fMLd999f8HG0Fv25sTWmQhbC2dsR31GeCdKxqvwvFPVhHTxKTuuXsk3zEKgTKenH
	UeOQqIYeqeWGBVaX/JNwJJOcAmvReSEtz5KodEM0qN0kwvqt5F+AcP/n7hbji8XP/KboOg8rG0g
	/fnOvRKQ7CeTJa9//d0TypAHZ1GQACYHwDL4TzFGbCnC7QDJER5vJDMo29SibrHkA3O8o8dMEeh
	iVd5QUVgIY05Fts/XmqxzBwWmDIhzsAFI6+PL8O0zKgkbm8aV8XjMgIzMbzvF+klzqXuun9OMKS
	FGcHgfzxp2UND6yB2bq+seWTViQgQhxoyKAhLHb7wAXZ05GY0iC5ae+b3ym8v8eKucVknPJZPcF
	QsELsm9i9Lh
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdcf8c089emr167994205e9.34.1798131002176;
        Thu, 24 Dec 2026 08:50:02 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a06::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm289294025e9.10.2026.12.24.08.50.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:50:01 -0800 (PST)
Date: Thu, 24 Dec 2026 16:49:58 +0000
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <ay1NNuagU6l4kpw3@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
 <ay0M5s-LZdaBjXSP@kernel.org>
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
In-Reply-To: <ay0M5s-LZdaBjXSP@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Mike,

Mike Rapoport writes:
>Nit: in this patch the struct name reads a bit off :)
>And even after the next patch actually adds stats, it's still somewhat
>misleading because it mixes state and stats.

Fair point :-) I'll rename it to struct luo_incoming in v4, so the users
become luo_incoming.state, luo_incoming.files.failed and so on.

Happy holidays!

Chris
