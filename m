Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966140;
	b=uXAzx8DMyMk9tggW/ILkKdpcVnjzRIQUEjy75+e/f3oFiZrIlEuQwD2sqFvIO2Poe4Ra
	 J+9BAgNclUzdW4JuLe6cc929dcC3BIS4HiOjPbZ7Em/OlTs40xVKe2i+shHGyxNrLJg0C
	 Fn88jScvHSwpGOI6TOy5f1m78t9XAA41E56SSFkD2dv9PKfyohkNIMbus2RuIpLIA7FtK
	 R9MPSl4n+FkMP59sBesce/SRWUKvB+IGkfwwFCsn1tizOHJsc1pK9Xvzw31tx/6pBSYTh
	 P1Pv2XAvuD9zvSheodh3BFCXFzpdTkfylj4wvrEUYiYv0HzCaCLkiOTq7iIX7DU+U/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=WkwAKWe23NeQjqCf/5dMGoQwdfN3UesDF1yvDUSi6A8=;
	b=AOONJ4IzzlJpRDtPoT0ha8HlQ9JFFwY500r2HM7fjMeJ70HMudW/UC8RVamhTenwDzfp
	 RddG/bYoEk5OAuejHMLk6/lNW5GBz8SB/vC8DiNgjasUDWlEI07VIa92cn1eTwpcMMgsq
	 9y3kqBUdnVSUdRMfsWMmNI/d/U0dWp1HQZYLybpzfpoJMPbvmoSbzho0Pbk8S3m3hq7/Z
	 3zX76QiV8Um6+zxVmkMzxZQG6PXL+0LDgpffS5Cv/TmS4RGP8psSZ0/YqbI+zAdNFPut/
	 YuH+B4YwBmSWzAmFGtisEfstC6bmfzfsoTjnLPGBVW7rKEOrMdm3G/Iak5POJQCe2Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IZ1UO5Vz;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E077D606A687
	for <liveupdate@lists.linux.dev>; Tue, 22 Dec 2026 19:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E077D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IZ1UO5Vz
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so736794f8f.1
        for <liveupdate@lists.linux.dev>; Tue, 22 Dec 2026 11:02:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966138; x=1798570938; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WkwAKWe23NeQjqCf/5dMGoQwdfN3UesDF1yvDUSi6A8=;
        b=IZ1UO5VzVotWjT6B/yNAjNej4R9KwWtAPC/XpGatZYwj/XE+LWyotJI8muJHsWO7pj
         +LmSvw0UWWQrjw2h0ThTJ+Bg37BSwC3IOEwgz83232Tp5ZOgMO7YGmaUapujsXH2ok4B
         oFmzZTkcVEu3Wyx+RyV0bq9FXa+XT4NCWwe5k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966138; x=1798570938;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WkwAKWe23NeQjqCf/5dMGoQwdfN3UesDF1yvDUSi6A8=;
        b=hG1S+4w8298Oa0pcGxuIxku777Qychg2gFCM0rau5F49IGoNcHJUHjigbYjr90WIqh
         S+sLeEUdvPDCPEzPeIDYNEgadWMacPegSxAf+v7fXUH6R8tchCiFKpMFqY1qaIEKsaED
         kf/HQ6Ltd7NBrR8rY0EGqpK9Rg8WHmIMZcSoxRilufK9eIO50l4lx+pj32SyhV63sMjr
         6pjvh3SFRDknJ2D88GAP2RakuMkdBwJiwl4NatI3MVCW5oC9mrlwGLJq5l/6IU3tZfco
         mN19SIdZJZqxAJ57OIwypi8RuPY3NP2GMCvvumQEArYuehUWrzokuZHnj72fmncfU1mN
         TW/g==
X-Forwarded-Encrypted: i=1; AL+hErHTAceD1edVVFrDvZWB4T0zlMxFqTFNhI/hAtpHzi0FdkVSLKVaCOdd7oQ9uZi8AkplvEbjNF/RtQi/@lists.linux.dev
X-Gm-Message-State: AB4q+uEy8THKQJHLoZ/nbKrlQ1kG+EvEMd6jjTdJkxyA5ZyJrWKEXuOD
	GAQyWMH8Bd0TV+U7yVW0g5F3DvlfQCR+rVedKR+MQVhgc46Y6X5ZIN3/Q/aRehQrsvM=
X-Gm-Gg: AZFdTZdVEby2rHhwmb4Igv0F95hGpPcJdbYRD0CEHj6HVR5vmfCUh7j9xzRQ0kYo4+0
	IW2LYbNIX59bV8Df37aMzoorZeudSQXbe8SEKocQA75S5Uv4A08upESNAIrLgLhEme+zq3JAiOL
	9xvH9775iy2kk5O11mweIqjn+Se8T2NpsFcK87Z4AlaYdKZpTQZyiBqyQAfigSn3HWpUsZ9MeiH
	Wj8sYaTp55TOINLY6xStS4cCHL9qzXgfxACU3kfnm1gfiRaPyqobRCxVEBfMNJvZLsd6YvldEaC
	WOGXkyn7EwMRh1dyrUfCO6eTT+LeopUGXFBQSmfmn0lcgkhswWsHnWoYvX5aUPYxgYr8cD7Yvy4
	YS1tHoR19UfTNITD7d04yN4Epa05qD8UlRYAcWQPP4hRK+3V8adTYO7KxmeZaIS1RhBPsrW6jzN
	OAu68AQvGKwsF1J9IdD0tmg6jjjhO11i/ET5BWabeYl5ixlAbWfJpcQfiTltatSZ7Te8Cpt1nLr
	VFdCjHf1n7IgrrIPy4q1m3FY/MvQI3hGXWeL99LOEb05tH8li4UKcevjq4F3CL7QoDSodLAeCGF
	196dq+SpdI5mHpENM69/ERWjm25tOQmhj93nXnMD2VllsPVcs88XYU5aP/Cdcc2L7nl6rraWyXj
	k5rdVYLArMt0Q6zIqVB8Y8uFRqpvo+uUDKlx2c7ynWN5EYPDEQ3M6Gp3i9OeKV2RlKQ2vtigPMl
	UausIh/Q919BoZQGZ3ZHlHb1GjH421Dv16mXpM0kL5V3cXcAxj5Vvwt5pkLWT1XBYzksL5tBwDE
	IgY1cwJ5Xtw
X-Received: by 2002:a05:6000:2ac8:b0:4ee:af0c:4239 with SMTP id ffacd0b85a97d-4effbcc9060mr3961361f8f.33.1797966138309;
        Tue, 22 Dec 2026 11:02:18 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm26453607f8f.40.2026.12.22.11.02.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:17 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:15 +0000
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
Subject: Re: [PATCH v3 4/8] selftests/liveupdate: catch incorrect file
 accounting across kexec
Message-ID: <ayrJNwdvEp2YwKsM@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <2d32f03a657786e0bd80ac64b6723c9ec1b9a1f0.1797802756.git.chris@chrisdown.name>
 <179788894483.2551658.3863805247396681837.b4-review@b4>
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
In-Reply-To: <179788894483.2551658.3863805247396681837.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>Worth also retrieving MFD_RETRIEVED_TOKEN a second time (checking
>files/retrieved stays 2) and calling luo_session_retrieve_fd() with an
>unknown token (expecting -ENOENT and files/failed staying 0), to cover
>both cases documented in patch 3.

Good idea, I'll add both.

>Calling read_luo() before luo_test() fails instead of skipping when LUO
>is disabled (or /sys is unavailable). Save any open error here and check
>it in stage 1/2 (skip if /sys/kernel is missing, fail otherwise).

Whoops, yes. I'll fix that in v4.

>With the patch 3 change, please also snapshot sessions/count and
>files/count here and check they are 0/0 in stage 1 and 3/4 before open
>in stage 2.

Will do.

Thanks!

Chris
