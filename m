Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966145;
	b=KPrws4DoMqiR0a0zqCI6EvBvQd2EGOwS60eyH94o6EceQmDHZcPWEIc8i8pSaBjBrWKe
	 /78Zz9GQWSvfO6UN7A0uZeMJwplzfHk2kvZQVtS/j6j6vy/xkREOR64UKtvUPqLs+1eH/
	 yX8UM2osI2S+6/Qe9ai209kukeCQy3PbZjG6AvYTpKhZUOtdMZ+aJk26pBsMVn/mYoe6I
	 YV3XKegJoYWVpHhX2Pg3kYaoFyIsxoXVnhVzMY5QhuygpF0ocYQEOEUhWnd3qfcSbugM8
	 QP6Fp/90+odWe+CAlBvfv8AWmoo+/lakriuKy85DoEK2Tm2orbonDnGSJ5l/8y4OYqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=vGTN12EnV9w9nW2i7t6onvWsjo42E2HAAWdEJWIZ6o4=;
	b=zkv9fz40UYrG/PK4XHEIojezYlEoCNwaIURzqxeMvhl8UyZ0HrtyXI4Bo8ytwtPS9C3b
	 2OmqNJ4pUZ1e/jxvegTzeDGImxF/e57LzPo8BwJZUidkW+xX4UM7Pi9WQERu8t/kqyMxd
	 zqmeqz9NWE5GgDheuOY/wW0NDXdeejJNE98j5PGWaLHdS2zMN1Qvx3mMEeRxyHAtHJ+w6
	 1rQGh8Iv/WsXHIeGGoOaMbkT4H1ZPACrkGv3uw4d0J8fMyP7QYCmpeHmep6Ph7GEeTH9A
	 jULfxeVakjkEKzTPWGeHLXNQVcB4PIykAGyd8VUUC+Nn43hPFge4+2S3T/pm6wezEeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AuyF8Tza;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EBA606A33D
	for <liveupdate@lists.linux.dev>; Tue, 22 Dec 2026 19:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9EBA606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AuyF8Tza
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eff4679153so802218f8f.2
        for <liveupdate@lists.linux.dev>; Tue, 22 Dec 2026 11:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966143; x=1798570943; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vGTN12EnV9w9nW2i7t6onvWsjo42E2HAAWdEJWIZ6o4=;
        b=AuyF8Tzar2RE5E00odm+utZWj2uUOSN9TYp0Kkd8DGnv8ws+OUeXEyBAbfYp3upP55
         MHUyK1vVU5HSjhYrKYRfKsqBPpjjfTqdJPxTikj+s0PsBsuqFjTbvVePlX/s9sMI8D01
         OPgmIqXmJFHU7klUYYTMESsRJ+UCLsM+oxiH8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966143; x=1798570943;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGTN12EnV9w9nW2i7t6onvWsjo42E2HAAWdEJWIZ6o4=;
        b=UqwdewABnZCHAyNH2pw6gLKc77182Y6uojTsoJ+lzGBJr8zQRrj+9TpfCMDefwtc2d
         CeOeYWukzAG/8hkU5Bn74Lq89igZ8nmGThIZMIWYQlYgHFYhmJBg9fytmzRzgu1lkuK4
         4ZtFZ0+eD5ayEgMsm0v5S0Saevsn6g47NUCM8Y4Cpnn9z73LGh++gJK7AKkjUZi9apY8
         fK7TZZzdIIb5QqUx13YeqohmppR1sOYdCtW0Be09v+FskJFF04q/3yEsCstdtC8h8a25
         e1EYeezYLu/JlXyAX1Zg1iGjGCIGsCLvWuR6f39Wjvzdn705NoI/wwl24fqxyBiFrcgb
         2QkQ==
X-Forwarded-Encrypted: i=1; AL+hErHxxS526VtEHrJYsVagqxFuPIbGU6N2buTxZh73DSI/8Y9qsDvfRUcluUXx2hSvi9WNBQeQ3XdDswwz@lists.linux.dev
X-Gm-Message-State: AB4q+uGPH7UPsnpcctuKfJvMf0Pcf4DLeR4AocpePMV54mgWouqR9Mz5
	qzDmBM4uj4vlDM3ONulqMTl3ACOu28FsRMlVIemzVNxe9EfhzRvmkcSfRxu/9bY0LOY=
X-Gm-Gg: AZFdTZefOxyHvnwvma8l5k+nkaGJSx7glNWYr8LYflho0g4KaFX6c/e3c8o2Wu3I+Rb
	/QiUWI8hpvhfvcTFR3azEKfqYmn5KoN4oD8Nxv7ff3ynTkY6jrvbZsX0UVrZQZqKqjWTYOTu5bS
	roOf5FLura/kc4ncB5zratFeMcBrGW3m4DioIJ5YI92b/KXRuNqkgHizGGBca/Sj0in+VV6G17z
	PH2sVmPjTJY/4dCGdSOUnmHrCwv8ME3XlJGY59Su2YBuW5QbwLW/sY+2kdWQTUiZmTRvEundq+7
	HRgMqZvBq1zwsA7ehus0NRi8qwoN8KvHveX/QnhbM2ycO+qQmqnljcNNi6KvF1B6qqT6ICWNJ91
	2C3xtf2/NWzfMkGZUQXfOLTAHPYPRvKxX/bjyXBfdkSfVVO5m1OQ56cnlBD5ZPLyK9kf9dX9cga
	tftiwpC5JXtrFeXVz+GNbTdx9CyBe95N+kmHbx4zS/iJCP+XumGjc4frvFrbcWEhHdHfqWWcAma
	+KvH/Nn4R195i+7j1qFCRgQnJZ6OInPsWefeKgRxwRl+i509oLPiBf6JcGwgbktAh7oUErw1e09
	3zshFf1OqlyP+v4P7CjyKnjl8Ztzx1769xxJUw/+mFN5JVxTQMij21juT/7Vw7Ro+rGRlzb8bFY
	E07u14eZuB+qxjFRi8+e7o3/TyAXZRYU9l4F9lyO4ggkIEOyR1UHZEy+EoRI5Tl0WnRnEBkfKsv
	4CwO4rfha9/HfnY0hCrnbzW05OUeJ3oDDrD081TsTQAssfQYoy+vmSoxK1nteHKFg8CnmJG59A2
	cJwOgnLZyXE
X-Received: by 2002:a05:6000:268a:b0:4f1:3e58:85bf with SMTP id ffacd0b85a97d-4f13e5889ffmr598880f8f.3.1797966143018;
        Tue, 22 Dec 2026 11:02:23 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef405b942dsm26495880f8f.20.2026.12.22.11.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:21 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:20 +0000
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
Subject: Re: [PATCH v3 6/8] kho: report how much handover memory is preserved
 and restored
Message-ID: <ayrJPIDSlTV9A3l-@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5503b3e719928702d49b24044d19b899fecd7666.1797802756.git.chris@chrisdown.name>
 <179788894484.2551658.12098689162788791039.b4-review@b4>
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
In-Reply-To: <179788894484.2551658.12098689162788791039.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>I would clarify that restored_size includes memory restored and freed,
>and that both are 0 if the handover failed before reserving memory.

Will do.

>Move this right after memblock_reserve() succeeds, since a failure in
>memblock_reserved_mark_noinit() leaves the range reserved in memblock.

Good point, I'll move it in v4.

Thanks for all of the reviews!

Chris
