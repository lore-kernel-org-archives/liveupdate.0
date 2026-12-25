Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798226293;
	b=AmWc0DBI78WEh5Oe5JZkLHuCokRGr9aHa4SqKBHUAwfvI1Vl/Tu85qiKfoU3faUOMGY6
	 A2yl/PCaf2QiJzyvycrFje4w2V+3q9SlNDeIw+d3auZUVcTBM2mRG7cKHouSV7IcX/csK
	 i0lUzQgb9bsKPkq3bUk6NztS1xjXIVuvyz2IaAUiK6t9VxNIKBCCZp5fhYHWuPEOINvLS
	 hEz/vPfJFKUx8NtCqVT3C8PNs7Llpgjk7w9coUsT3XD1+df15hWyrgO3nYWV7f01hroDu
	 seUHoE5US6RfhC+b5Qwxu3C/Y/ocj55FH7dRoxYoJcnsuJgKr3vTCJG/odcbFwfeK2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798226293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=QZcMJmW2Hvfl+m6Eyyt84DAt2LPVJH9julemL3SCY9k=;
	b=RORistWDhQ60TR3dg79f+wfTOsbcpZc1eVIP/cmpNwuvPgQI+huStzrIyPvurijqO9mr
	 Qw1XzAaSo6XfH/3TXp02tEf8+zvwzPpPzrxp7xtXAbv2aM3v2Zu+MXshu+qgWxvUyZEVa
	 R09Bx6OPgHk5zXTboZr4Ncpf/XtzHdN4QJLFG4lhOD3662rMsmlFAI0uIUU/Nb0zSrWhN
	 Gv/RO/CxWOrCYDoN+YOWmqwLrI4TyJzX1u2Id49Xs0sgTGw1DHTgWQbGWsDCqlPw8u+Om
	 oSfgBjkgTfDks2sYa8v/lpkHcJBmBwl3B8Bp1BGBivq3PCBOVgyaqYWpF2zKcGqeyYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gBXY67al;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5017B606A31A
	for <liveupdate@lists.linux.dev>; Fri, 25 Dec 2026 19:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5017B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gBXY67al
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso29164865e9.1
        for <liveupdate@lists.linux.dev>; Fri, 25 Dec 2026 11:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798226292; x=1798831092; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QZcMJmW2Hvfl+m6Eyyt84DAt2LPVJH9julemL3SCY9k=;
        b=gBXY67alyQwedq9VSSZEJ3DkbBi+x3z32sc1k2BVSYT7wHOcJSXeaoFPfMFKCK6NEY
         6WzMsL42cG4c6r3hnuikuQcoj9BYZdZ7brA0rMbDeFDiWEWmiPkKzegBAIRb791boRNj
         EbxDeaNBLAujveYxTphZiovFcDOpM9OOxC47k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798226292; x=1798831092;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QZcMJmW2Hvfl+m6Eyyt84DAt2LPVJH9julemL3SCY9k=;
        b=gufqui2I3zvwEdU6AJi+C/+mVChcue/1C3XKSpxrOg1cBr4auoriK6gsDX3HwgxOcC
         1zojkY0xvpWoj00+8RdTwjCH/IbtaIWn/KILVMmBUoqL4ATnr1iIA6nQOzHxCkefXhTr
         890pSzJUUyZRUCN/d+7Hws3Oy+QKCX2NYfNJ8eWuD9MMXmS6aIRzD3LtbsmW6Tkf+TTL
         luR0vWU2nGKgFFTdWBKEi+u1nzjWOdd+q9i2ZYz/bZM1frPRhItPv88JyI1ZEizPoXSJ
         e6xBqEPvB2IbbOTtR9xlhXla2CsR/yC7zFCX5wCjcrXHpjoAUN87VLa5VEEcAaOrxOHK
         dHvA==
X-Forwarded-Encrypted: i=1; AL+hErGpS9vSCCWzQEQJg17jko4pUil3NQlypb0cij5xA+aJtMsl2cvjv5k5CvztysuXpZnqa/Z9s1HDCRqx@lists.linux.dev
X-Gm-Message-State: AB4q+uHlw7768YJVa1E7ikif2yDQvMaMl7v8GRitrTHBP35GcKercwFB
	d4VpS1BmUwMQRJOWrAMkA6GoYsCED4Jnj+wQbbi3aJKzHT0+PWFz9fPfsQ3xED1XKZU=
X-Gm-Gg: AZFdTZcK9q/DwTUVdw5nVziJEG0VOnqK2QxyIufZxTZIp3QMPO2PvZLIiyB4K+IPIBI
	pbKbwt2W0LCie+veUtz/07qtYx3SPYJ5jKKm5eaZxpUf+ZVfce6WWEjI/VJsG2TJn5fc9+03LMf
	Rvg5jaR+7889wZOZUE/4aWnaOXVLSiYrNoAda2ytVtq3eXY2oDwjZu1g1W6SoYgt9n2ykge6W1Y
	hVzSheRNKfu8KL4xvXJd7WLGsWNcb/IkeqNsNkwX4CioiJWOw4iOYw5Za8HTn1O3EZi1eyPc9e9
	9+DqBMQ10YeHEBLYD1FgFsRveuLgd3To/xqhhLD6KcuE/sFTAuLwSVGn6CQNia2y2KysI3H3b0/
	m6f6SYMkNrNOzDowR8iIe0ZoBbGGuZD7KZQE2AaNyQ2/+4PRbyHr/HZxS911SQXwbiPEWGFAjQy
	UoNC09Lg2G7VqVE9x5tiUtRHWIlZ9PnxjTiOojoEnCFvjtOGZi83qhjJ+YiSW/3sGGSD+h+h0ua
	TPe6OvGexC2j7UBMhm8JGkktyY7neGdBJb7YoD83+qtJAz6IJaHwwajO05ZyTcHLM8ttzbKHlTd
	7Z4oOaKnTtscA1W7OxsmBXclghzZp8ozDoD+D2UP/nKNjkeokdK8L8JLcx7xD750Qlhx+twvwlN
	Gfd5XdaSwFg1IYXhhhflRQrTR18Wc1IMZ1+G5LLPaM0YzW9W/QXRDT5CMXguC70ToY+GENTLXO+
	MZ/imIyIuC5UQT2c5ha/aQKQAYku8BxCUQIyvneKIxH5L5jDgN+T9pQ0OzchHuYNb6KweBvVuZh
	cXi+wGf
X-Received: by 2002:a05:600c:3e11:b0:4bd:c5d1:e11f with SMTP id 5b1f17b1804b1-4bdcf8ed148mr207644025e9.34.1798226291854;
        Fri, 25 Dec 2026 11:18:11 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm440508825e9.8.2026.12.25.11.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:18:11 -0800 (PST)
Date: Fri, 25 Dec 2026 19:18:09 +0000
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
Subject: Re: [RFC PATCH 11/13] liveupdate: cpu_preserve: Check parked CPUs by
 hardware id at boot
Message-ID: <ay7Bcexyv5eql8Tc@chrisdown.name>
References: <20261224124132.27270-1-ddinoiu@amazon.de>
 <20261224124132.27270-12-ddinoiu@amazon.de>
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
In-Reply-To: <20261224124132.27270-12-ddinoiu@amazon.de>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Damian,

Damian Dinoiu writes:
>refuse the handover: hide no CPU and keep the previous kernel's CPU
>memory reserved, and let the CPU files of the handover name no CPU.
>The parked CPUs stay parked, since CPU_ON fails for them. Refuse the

Well, that only holds until the next kexec, the kernel after it can reuse
it while the CPUs are still running from it.

arm64 already refuses kexec when CPUs are stuck in the kernel, but a failed
CPU_ON doesn't count towards that. Maybe a refused handover should do so so
that the next kexec fails instead? Either way we should think about this
more.

Thanks,

Chris
