Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145193;
	b=yI9CZcHg7aQcSxDbnaxFIArApmJGLfoT//4GCqm4bx1XEk92fX00DDykKSuCixN8CQpY
	 NPcV96f7QhSBygAZNeksC+8rNKs06nBJ4jetICvuUxOZeRJVzrtgJniF5DTXR0XWH+sza
	 IVBZ3bcLaCg+c7E5Dk9KVhcR+aOuNjqGVFh+1HNeyQ5exyvXJXuBI7XAbRrgMplBKlL2L
	 i2F/J2jpwk72Idg2ysOCCRcYjtdt52PQr3sI0ZYtBrIcOL8tcvzMgwMI88jkHbg1SnUZT
	 7/pv78tMA0hcVPtfQpaZiVmiK0eiqb6ej5mSvdhH12a6MQIuOyb1dSGjkh1jRnnNBKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145193;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4wuQ/FviXE318lWOvZV/c2xiPhdT+rHclxkG9i+0JYk=;
	b=O5GC77D0UUJgA9gGZu4aiz/aAjtMxEWxIrvKWHb3beYnqNw39hGh0IrKfP5E8iPI5LJD
	 pMmOh94MEH2uaYER5iZ8GDrSqiGGWwsQY97A3bZxoDvvIvk+XXRHxK/hGPdkYhq1gRiaU
	 +HNciur9a4dJEsHI+TXbCjZI0g//MEr8tETCfqvz1M07R1ncMbWG+P+v0TTh/5K6uKbNi
	 GXa4Xpk46gxCSTIdtzCgCXrnSOO4buAlyB60IWBpVaar89Csmp2wrX+fzKbpSyO50/Upk
	 O8n7mfEUo/8lad3hitaT47VFNoCX60FcOH9KhGLIJXLwfxapFz7NFxOQvZ5kJS/QZww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ov5mt7CD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B2E606A31A
	for <liveupdate@lists.linux.dev>; Thu, 24 Dec 2026 20:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ov5mt7CD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2699B1F000DA;
	Thu, 24 Dec 2026 20:46:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798145193;
	bh=4wuQ/FviXE318lWOvZV/c2xiPhdT+rHclxkG9i+0JYk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ov5mt7CDoPat8ex5Ok9SKeTMW+Xe8woOvTYtYS5t1H99cXCSrMWZR3t9QQwKSPmgc
	 cG70vST9G+Q7db5Z2maZ/D/Cxv1KCAybKJSms9buzjdMxnAsKjobYaRYqpNDyId5Iy
	 vdXhaCMSK3fbVGRmqf7zx0NpxEq6JeWJ6ZtL9jInRhhGotFLei2IsY4J6gp9eurINo
	 9EgQbuGqmGT1lW/pL6SVBUVqWT2Ml5wZlwgaWkDJfFW6GaOCkGlI6YkNU/AA7bwFa5
	 SUeLTnYMpUEGMAEDfb7avJ7NGc9Jy0QGJlJQ8Wwn2GVuaDkMfjjMAAdshvrRTvtq7A
	 WuWPs7FEu1qNg==
Message-ID: <sashiko-outbox-287687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 0/7] kho: fix vmalloc restore and harden early boot
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, arnd@arndb.de, bp@alien8.de, dave.hansen@linux.intel.com, david@kernel.org, mingo@redhat.com, pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org, x86@kernel.org
Cc: baoquan.he@linux.dev, catalin.marinas@arm.com, graf@amazon.com, hpa@zytor.com, liam@infradead.org, liveupdate@lists.linux.dev, mhocko@suse.com, msalter@redhat.com, nivedita@alum.mit.edu, vbabka@kernel.org
In-Reply-To: <20261224202839.438231-1-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 20:46:31 +0000

Sashiko has reviewed this 7-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224202839.4382=
31-1-tatashin@kernel.org
