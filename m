Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966138;
	b=R+55x4m/mzXkjxoyR27OjH4RFwg3iw3hTaaDUPTxIMZnAp022jhQap0Ew8hsi/kZgtoi
	 6QyAt1vScY2kxXX3Qqb67oRue10Q3E8mlz3+IWcWEfpaEbU1dNufsKJShGcQVjoxqsY8Y
	 3KB1Ha1/yEYUm9g8eX4XpOx2qR7FnzgsXGUXPuB+0RLISBPM7zP/tN5s/p8kTh8CuxTFh
	 9J0JLJcjBFcTPpVEDnReHh+bmfkU7kZ82jCBctv7VxL5W2lbzIMVQPoZj1Z+OLJwtO5L3
	 ztupweyjhnDzyZ39uuVF4ELZOkyqqzyyqKw4y9RbQz8u19w5KiSIlCvPmniTHu8XSyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=edofoGdBf7z6db1YQUaFwFQEPM8TfbubHzQJUMn6wS0=;
	b=lhTyujV+SiB8HO5oTiKrDjRHOq+yQJIyINMXFWguV+B/4Dfjg90wESFKdQZAj4kr3jOl
	 9RmzZVo39Rlevi4Krp4cA4dmMZutZAYC/Sk1lkaHEzMkj997zAk7YfIv8R68AvLflnwvo
	 Ac5uyUcu5wmZ5AsRGoaNO5WdUEDUByHzAPTaKgm/n4dn2wbxYD0P0tbmDtWuxnlUry0gz
	 dgHqoicyg2eJtFB4tbDspfomL8M2iFHDUxac2q0jsGZMk4h/XIzP9jUZQMD5MvvrVydIJ
	 RTlwHemIexZ679h8hJ82CbMnLNXXQ/+c0S/IMavxhdoeVBDB9VVAEmdBazva+LVAzLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Gxt2cBKx;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B48B0606A682
	for <liveupdate@lists.linux.dev>; Tue, 22 Dec 2026 19:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B48B0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Gxt2cBKx
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so9141745e9.2
        for <liveupdate@lists.linux.dev>; Tue, 22 Dec 2026 11:02:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966136; x=1798570936; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=edofoGdBf7z6db1YQUaFwFQEPM8TfbubHzQJUMn6wS0=;
        b=Gxt2cBKx5GDjqzfo4K7IiwM/QymA9UCzi/3K06A4fSRrp8eZMgivBiHambPX/UUB3u
         sLWGaz7pjjV2ukn8arm1lp1ykqbhO46cUk8uXKiVYDaGCcDAai8116NfPEyrz0lB5Nzy
         hUe/DYJVjMdtI5Bl7FWQDL/Zx076vKbbKCA5w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966136; x=1798570936;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edofoGdBf7z6db1YQUaFwFQEPM8TfbubHzQJUMn6wS0=;
        b=bzIZHjME0ZKRxpAl+D2d4xNfmaWOYNZpHkERNtEoYcqvmEOYZfPTJ+yl6mqtbVQGTH
         CEJoYkXXB15LMq5r+qY5HH8nJsO9gteKe08qlsE7pFKL7KpXIcSEg0TRbSmJH4AuoymG
         WxCLJkjUV4KLEf7ddPPzR3kQinAgoMhcnD0atJugc1rNvgoIPtTRSMLPVJXgiwoiQ3VL
         7R+QvqJqpqTOSo8gU3Lvx7yrrQ1ntrl2v3C9aobA3bsVQCqiygO9ZQFLvS1khO/o1nFb
         niRlKkjJhUgYlc25JB1Z+V/SlJEj2t/qo7YZgK1wH/jNMZV0LmBBE616PX2rqNWwBWnn
         kMTA==
X-Forwarded-Encrypted: i=1; AL+hErEy+6UUJyNlGiFBNz8hyANZUUHLpgF9Nf2a0FAibcd70ZwAZgKg/hCC6QUrmV1gSNkqFb0qymMjFun1@lists.linux.dev
X-Gm-Message-State: AB4q+uFO5MNrAcfZIUbhClkg5bRWcpiGRtqB/TtHRVGrwTRR7aBRgLrE
	P/ulhjR85LOJiU34294bUDqzjqnaemLz7xhVLzkJrlXE2ydM3KZ25XKdPl1Z7T0G9pM=
X-Gm-Gg: AZFdTZe5mZJesv2wPlsE09P1SUef7NkkWqDtDxWu3fJ4ntnZEnP5+GbeMS/06blig+r
	tsR9ZgYbdE9N7zERChyQHGGusWrB42VfSA9VZpJWP5j4KD3XBbxZIC4NQpdldivF4M6nRGfDWwV
	mracxcYxcmAbUd0Rce8DHYB5AFQxRqSl95Z2hEDWW7fAC42RIk1Ei6hjDyKAROk6vVjv2UGAkIv
	bgD793/q6DNzjLzW80noaoDK2X/r88JtehAb6Ool7i0WXti8etrfA9ogWE60l9rpyBzpsIX8PEN
	mwanK2akV5sgNpVW+s7iW519a8SIqbZ9Pl5cLqSOujhtaCQzmDWemzWmG7AvlFB5NuGTLTmcMeB
	CfFZjKnfzyk6Ao69L1g3RjzhK85TpnoN2fWnoF6b6yJrOtaYNsd+y8WFdwUcCbCf7iAegVtHnay
	98r9SxwQBzBS/b+BRtfVJptMaRjhREFv5v9b1zbki7yoI6qSVPzub5ObEKbUeDzZhE/kk839WSI
	dsRiM2aPMeFQ33CinfI1AqlM+YKGi12jFwHYMNoVVYSsxZDJnNdAmb2s8uqtuPg1AzYcGGR0ZwZ
	9s2OtR3njiLQ4BCFpvkhK7UrYoB1Mhjdd5T1H/SFONsUuzsjUoDHyy6WXSnV9OX6mFZ2g7s1N0i
	6dKyin7RDrtAaTc5mvq5ukzPCNax3MlGh7Qt9H2ezru6IG8PViMyCHgQUzimH+xeL8mZKPZzMSz
	wgiSboyvDHrguBu+AKSuWspOGqkfKaHlRzRvARJhpisWP/cbjqKan9uEZSx24pxIzJD9jEArpw1
	/+kGZOlaP8o
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr62272235e9.24.1797966136016;
        Tue, 22 Dec 2026 11:02:16 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm20843028f8f.58.2026.12.22.11.02.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:15 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:13 +0000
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
Subject: Re: [PATCH v3 3/8] liveupdate: add sysfs counters for incoming
 sessions and files
Message-ID: <ayrJNRpVkxj-yqwS@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <cb8c6c559f619b4d30f9588a0a2e09a4738dc7dc.1797802756.git.chris@chrisdown.name>
 <179788894483.2551658.7543600994601118990.b4-review@b4>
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
In-Reply-To: <179788894483.2551658.7543600994601118990.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>If we populate these in luo_session_setup_incoming() (see below), this
>simplifies to the number of sessions and files handed over by the
>previous kernel (as recorded in the incoming session metadata), with no
>partial-count caveat since both are fixed before sysfs is exposed.

Good idea, that's simpler, and the counts are there before the first
open too. I'll do that in v4.

>Please add: Each file is counted once, when its retrieve outcome is
>recorded or at session finish; lookups of unknown tokens are not
>counted.

Will do, and the includes too.

Thanks!

Chris
