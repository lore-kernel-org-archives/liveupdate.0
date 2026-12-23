Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056121;
	b=zdQ3iAz1N7rvNCxEMDPbE0blVppH4dBIfnD1w4zE61TxjSoRmCZ/N7ELTrPb0XaPfafx
	 x4vcvjeUKd/2lBgaW1FQuFtWybSczBBTkkAfofkksISJLRcDReI3whVAQ324MT1KyX5P3
	 ved9Cas/rK+srOme9EbNV2Zsh5DROcBJjwTwWs7YSGR/FI9Xyfw+KgJ7rKMIdqyobSa1t
	 coaYcncYoG4tXT/XQJUkBZFrytq8szNQ5HMymuxxDH0MCnX3uM/65qcqNTM4hQ2ajBTgD
	 b9Ez8TM9e0N97D6NA36aS7nfZf1FgrxINcQRwQHKblUorsC8roP1N6lbqGQWstl7leA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=UIs9DyDyn5kbK7cSiuM2zYW5XQ/0kE3+qb7M123IK3s=;
	b=UQd1huP5P2cigff4GHBQugkVMOxzy1ulmZVAv9nE1WsEBei+Ncn68ap/yAZj2D6ozbQD
	 YHPwmwFWvaG1kppT4w5JvPk31T5mz77Qm73PJuw4UF05jBXs/Cs8wLWOztemCVNuYtof+
	 yjmqBuMGacFKZHiLwFsBP50cW+IAZ58uBSE/O2Jl0sOZ8Z35NnyE4ocPZRlkKJrfZ3s8B
	 eKX4Vlbpyecjr1kzgtpIoR4xok0GGEkEDv09Y8LJeufzh1djKckojyS0h14T5fyaUUzbC
	 p41SqoL7Gu5BHdWAa4Yzks5J8MLZ0fv01gDlQe5z2RA321u5kjVlgn8lq0uyngBKhYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gA1pgz9F;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775F8606A31F
	for <liveupdate@lists.linux.dev>; Wed, 23 Dec 2026 20:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 775F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gA1pgz9F
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso16468965e9.3
        for <liveupdate@lists.linux.dev>; Wed, 23 Dec 2026 12:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798056120; x=1798660920; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UIs9DyDyn5kbK7cSiuM2zYW5XQ/0kE3+qb7M123IK3s=;
        b=gA1pgz9FW6dE5eYyxNG0GJRUL1mp92ol/J6RHTY9/4XMmzs4sJPKPrnMdyhRu/6TA6
         fYuJQBuxCzKvBAp2zIR/xULSqubyggPsY4UmDlPBG/6LvAMCYkc+7MkMjhwoBUHYgyil
         D00IuqD0mtg7yCSHC5MAxYLumc01iLq8NPnDI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056120; x=1798660920;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UIs9DyDyn5kbK7cSiuM2zYW5XQ/0kE3+qb7M123IK3s=;
        b=qdImf/djlu1QNcvxTgf1WVCKjQRh/p8BlrrayjLrBjcS0isS5a2rZeuXalM8AhNW5G
         +jtw3U385NrTiGjdQHYshqnFabrRNT22JDmLbe1aGbjCeLWVUdfaGvbMC3DeJJRC4Fcd
         M28eaLAmIBYuDIk4Ms+GiE5OPbzfKhPNWNFtmeFEI5kuLLEyJ1umRutS25+R0Fmo9QYj
         A0uZhgdHHUfMt2vbJ4zRDLprH0RsLyi+YF5udKaKpH/BiTJQPRmspQD79aUdy1LTVcA+
         GP/n1rd6fEB/PhBjOTtajQnvcPgfk/1upUGCCrCVj9szsmIbkTtgybTngb+E7IUxl+ED
         NXNw==
X-Forwarded-Encrypted: i=1; AL+hErEgMcnVTdW//IHvgBdIu3IqbK5qlkk9LARAPtx8N0bYMBPAnb5znHrHD+i05SrTD06h4zDvBjH2w2fL@lists.linux.dev
X-Gm-Message-State: AB4q+uGzY9XPFNI4/ZqWlDjW0YWForJDE4Zb9UvVKORPNmdI0m3+nlD0
	brnEHo9tm5IhXw43yihqE4KWnZ/0qlweBPMR5ENbuhhwCI+YbbzzALgyIOzFNPZO/Nk=
X-Gm-Gg: AZFdTZeO5v/hTCRhJ1cD4URzsGqmmLTf6De/Y9AvfRDabEAftHE2WAuIiQN3Q5UI2jK
	HEeCIuCZRU37wEgG1KGsLVSyiTENJlEgxCCQOPEaiAlxAF28X+6E1e+TF3Gi4bB3UGNFN+xXZH5
	TYMwEouBKQMS1cUQn3rq53lah/mYNsCW2QrZ+9wGOUyTZDk4NSrVk0GsbwagYPXCzJ8vFv/z/3N
	mEz+7+szax170fwkILwVx6u+0KOibswUM5yF0RAtmxdE697Gs8g3qQZzK62ndkEqrLC0fcVGTgg
	hnaMV1RYmV8SAMO5AuVvFTeKfr/4p1Q7mg0yAtShZhX3hwe3pN4CHEIGVObzwcVmwAetER9ic5g
	b68JltqGDOJhPyE0R1oXDvJpQ+OXGqkjji5Qe2A6YMvj38ovgOB9DkM4n83XiBHs02Y4kTErIyR
	CdjNw6o/o2PTq5D96Xd/wk48sbO2roWJxCeW203CkwEfLSqlVggyRJrP/4hbjn9rTmmImctCB6Z
	V/S/eg3fpfm9CdcoGZXi3DKf9Zsft6r6Mm63ff8wDZSGjYlIsnh70qaTN6VkULWw1ZzKmgPqIUF
	8ftevf0/+zTT76Bt8yX3ofIskXAUxB8Z+h3F4OHTBns8txvKO2t6UnsUVuFlI5bPVeT/EkLH2mG
	nADi5kkPodoVLSXY6cLHf9Mhcec2+mjTREoQcVfZWiJg/dnrmoQm0pwgDJXawpwiTHJJQJwXmri
	5UxJS4iZfvaj3enlrPKXej85TZT0MAze22AX6e7jQR1lbyYKVMxOKT28NgEV1Hda7t6OAqdZvtb
	dGSXXkL
X-Received: by 2002:a05:600c:468a:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bdcf8b771cmr133617325e9.8.1798056119799;
        Wed, 23 Dec 2026 12:01:59 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcf88c139sm147200525e9.9.2026.12.23.12.01.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:01:59 -0800 (PST)
Date: Wed, 23 Dec 2026 20:01:57 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: rppt@kernel.org, akpm@linux-foundation.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, pratyush@kernel.org,
	liveupdate@lists.linux.dev
Subject: Re: [PATCH] mm/memfd_luo: snapshot the file position only at freeze
 time
Message-ID: <aywotRgp1Y9B2Q00@chrisdown.name>
References: <20261223153030.2289743-1-tatashin@kernel.org>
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
In-Reply-To: <20261223153030.2289743-1-tatashin@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Thanks, this looks good. I reproduced the KCSAN reports against lseek() in
both memfd_luo_preserve() and memfd_luo_freeze(), and have verified that
they go away with this patch.

As such:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
