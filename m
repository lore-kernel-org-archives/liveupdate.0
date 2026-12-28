Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.155.198.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798472138;
	b=J8rqXXmyjYUVVucXV//M40Foo23ThNrFat7GeF+KqwErFUhzr3g8m/E5Q2y25VsGqfXr
	 OFB04HIvjMQQZyl7ZAARFcggU9/xS/amlYns8EPnIYo+D1rAq43RCbLh69ZUEfcM1QLO1
	 9eqR8N+S6FATZqZunZEawFYqhlrTwfS2c6br5+aNYPWUKc+HJUBprCAL76Xom58UNkwdc
	 C8IE/oCnOa4d3C2X+AVuo4jGzuGHaU2F6D63GKz8zZLXVu0RMxSSHsH7jR/3QOA1dISUL
	 DSwK93+GbR3kpDKBIDC3eKa8n7Z4OFiSqss0xMnXOKvA5lTIUvCCLpcYFkRiIFj4cKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472138;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=j3cAcuIXj23yscoMOz8KLW4bVmQdwtVBGbZJ5Bp009M=;
	b=qVWUQxy/Jkx0zfJzDGtshJMXFMsHSAJLvsNunTq4uY4XIbrBqpREY+5wC0HCHuA7leEN
	 ERfTE1aYIfOurD77+yseiEM73TMGXlMOuYmU4OsGwpbqTuDH9PiqZlm8gpYJroTL1GJE/
	 RPfRVQy+wJUOIoMIMMXsBQruk0YBvVrZb2KryuDXiJRH6n3zORG7Bw6EJQDxhuoR0uJD7
	 IHD/+7viWFgGKUwaaWhD7C7fqrVodmNNERb9cIzi6UffRPHMs1N25cwBmibkrpFz4zDQO
	 t99HPqJyZag43Xnbno+3njvSsA/z6UTkZ0EPyIlEbKCMMWaM+H9Y8KbYsL917XoHEXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=RJFuLBqG;
	arc=none smtp.remote-ip=35.155.198.111
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA900606A31F
	for <liveupdate@lists.linux.dev>; Mon, 28 Dec 2026 15:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA900606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=RJFuLBqG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798472134; x=1830008134;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=j3cAcuIXj23yscoMOz8KLW4bVmQdwtVBGbZJ5Bp009M=;
  b=RJFuLBqG6Rka7zmaOFoerw+sfyRG3IZWpjRyJAae9xDaBU1SmEujxS5G
   17A5uTQTw5XbwE0IJPjcgTPnSHp3DZQRwWZ9tYTYqXc93fyvzE6JyIfiT
   vVrB45XcwdtOhMXrNBzU6G+pE6RhBLpxCIj9uyJSc0OrHsowgnBwH8Vn9
   IKfWQOUr0GBjoFsfk2NQcbEPvmGSwdn2Phf4SK43zqHW++wKeuLfmffw+
   fIpPEFGUWsbTRP64C6/16y9Xzj9JjzyMrCSo9fES+bN26n7PHLTCM6aCt
   KBfg961hL4A2ujG/ChBylGb8OX8pP3OGcliKXlW9wGS68YuA2j00etRdU
   Q==;
X-CSE-ConnectionGUID: aWhReh18SE+LzfsRjdodeg==
X-CSE-MsgGUID: zrQRlqyQRt+aI2SqazPBbA==
X-IronPort-AV: E=Sophos;i="6.29,132,1794873600"; 
   d="scan'208";a="38213015"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 15:35:31 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:24179]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.17.185:2525] with esmtp (Farcaster)
 id b10f0e28-bee4-4866-8523-babd4702f4bd; Mon, 28 Dec 2026 15:35:31 +0000 (UTC)
X-Farcaster-Flow-ID: b10f0e28-bee4-4866-8523-babd4702f4bd
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Mon, 28 Dec 2026 15:35:30 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Mon, 28 Dec 2026
 15:35:28 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Chris Down <chris@chrisdown.name>
CC: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, "David
 Woodhouse" <dwmw@amazon.co.uk>, Evangelos Petrongonas <epetron@amazon.de>,
	<nh-open-source@amazon.com>, <liveupdate@lists.linux.dev>,
	<kexec@lists.infradead.org>, <linux-arm-kernel@lists.infradead.org>
Subject: Re: [RFC PATCH 00/13] liveupdate: cpu_preserve: Cooperative kexec for parked CPUs
Date: Mon, 28 Dec 2026 15:35:16 +0000
Message-ID: <20261228153516.79775-1-ddinoiu@amazon.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ay7Bb6ZNOx8ZN1ji@chrisdown.name>
References: <ay7Bb6ZNOx8ZN1ji@chrisdown.name>
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Hi Chris,

Thank you very much for having a look.

On Fri, Dec 25, 2026 at 07:18:07PM +0000, Chris Down wrote:
> I think the general approach is right. But I do have concerns about that
> every CPU parked without a workload is now taken back at boot.
>
> Also this oopses at boot with BTI:
>
>     Internal error: Oops - BTI: 0000000036000002 [#1]  SMP
>     pc : cpu_preserve_early_init+0x0/0x124

The cpu_preserve files are built with -mbranch-protection=none to
prevent PAC key mismatch aborts, which also disables the BTI landing
pads. Could you please give it another try with either
-mbranch-protection=bti or CONFIG_ARM64_BTI_KERNEL disabled?

> Damian Dinoiu writes:
> >This RFC presents cooperative kexec as a release mechanism, but it can
> >also be packaged as a workload. The incoming kernel would then look for
> >the CPUs that run the cooperative workload and release only those at
> >boot. Cooperative kexec can also release the CPUs of other workloads,
>
> I'd do that. With this design the next kernel can't tell a CPU that is
> waiting for it from one that was parked for something other reason, and
> userspace cannot signal anything either :-) That seems bad.

The next kernel does tell them apart by the capabilities in the mailbox:
it releases only a CPU that waits in its park loop with CAP_COOP.
Indeed, right now there is no mechanism that userspace can use to either
set the capabilities or choose between different workloads. We should
definitely add those in future iterations so that userspace will have
full control over the behaviour.

I would still prefer to keep cooperative kexec as a release mechanism.
It could be used in case a workload exits early, or even to release CPUs
after boot. But it can be easily moved to a workload if needed.

Thanks,
Damian Dinoiu
