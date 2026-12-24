Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116240;
	b=lmEteJaDOTpYtulrjrr+QIs3/d/7f1G3qBt6i5FpixMW7+DEEPlFf4eUQerivjG7xL4X
	 JAUsIfIvvw7ZqsVqWWjK2TSD15dqvbuNIaTbjY5fhiyQSq7A04MqK6snxP9UGy3fqbeLi
	 51XfhaYdlLEf1cVcVwM+Qtwn4eqTEx1hL+XvC8DnvW9iWaADbkHRz1MN0Xw/rWNFpnOUf
	 z8ppWU+asoUHr9Tpv15YNtUL7u4brGr9qP7iMYs10aqQ2zTnxtfAiwtB44kmZMS/4k1NT
	 pJuveuLyTy00dSJouXp07d1sq8z/ox2Kxb9VD1SApfgJm+wwvBDzoQzvuYih8IbIizA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116240;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=6qOpiLrIFomIQprpLSPaoL06Kzeqw7jve+xMCH+HP+8=;
	b=jvHsvECYtTXDJtJWLS2yO7kBNBgf3UQev0t5MvsxdpSxpOBbjqPAixNUOYoBlhSEbz1g
	 YmZLa2KkXqfAIDYyxb2OVdo6YHkCw1ya+9h7a7VfnZxZWbGxbNjnjovAK8d5mulzjR9PQ
	 0cogAio+yxfFizJIOMbnFKlLSDq5DysuXSLru0211/HQ3ha6oIzTIq+7lEw5zC0DQVdP/
	 Dolp7uoM6KWbf9VtFptdbAKRwA55/YPPhnbGyxAP2cTL3YE1MN+dWHbN8HMyF40CDta/k
	 LC1o4rX/qm8lKYIVDt4LVWH1HQBBSVlHrdSrQqQPfjYYL/a6xEIxRdxQeOCgaVg6maQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b="hf4R/k5U";
	arc=none smtp.remote-ip=52.13.214.179
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04C9606A31A
	for <liveupdate@lists.linux.dev>; Thu, 24 Dec 2026 12:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D04C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=hf4R/k5U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116239; x=1829652239;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=6qOpiLrIFomIQprpLSPaoL06Kzeqw7jve+xMCH+HP+8=;
  b=hf4R/k5UPi1ZTaqzYBRUvo3rGd3isEwNiBk7j0ASkH99MfGEhaspTZrG
   nlq25d2FlJvDPwJ0Bw5H8FS32Qr2CyzLoM6lGMPW+fAoce0+oAg72zk7f
   JpWq80epnAXKz6lsHtNDSui9DXhc6H2NTa2lqKPptGhrCWpXl8out9gKH
   SNl2d+HxDhUPJskVc34K2ZbQXEF9um/6TiXFB2SM8MMD7WNP9Msw1R/M8
   n59SJPrZjxVDGJO/P4mP8BYg3ODN/yjZ6Nc7RxuxaR4bNsKTWnN06C8hb
   09agZBgyx0B/ASTUDcD1Ep/BX9Io/cAqZwmrPLkj3SLEz1fIQP8YZ8o1+
   w==;
X-CSE-ConnectionGUID: RuisDywtTGOljEuzSRJSEg==
X-CSE-MsgGUID: N1arHimqTvuhrJFgRTyrsA==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37838609"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:43:57 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:23090]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id ca42dda4-f823-4728-891e-3c6fc1343cea; Thu, 24 Dec 2026 12:43:57 +0000 (UTC)
X-Farcaster-Flow-ID: ca42dda4-f823-4728-891e-3c6fc1343cea
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:43:57 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:43:54 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 05/13] arm64: liveupdate: Turn off TTBR0 walks on a parked CPU
Date: Thu, 24 Dec 2026 12:41:24 +0000
Message-ID: <20261224124132.27270-6-ddinoiu@amazon.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224124132.27270-1-ddinoiu@amazon.de>
References: <20261224124132.27270-1-ddinoiu@amazon.de>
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
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

arch_cpu_preserved_park_init() of RFC 25/46 [1] writes zero to TTBR0 and
leaves TTBR0 walks enabled. While the CPU is parked, a speculative walk
can then read whatever sits at physical address 0 as a page table and
fill the TLB from it.

Nothing uses TTBR0 while the CPU is parked: the park loop switches only
TTBR1. Set TCR.EPD0 before clearing TTBR0, so that no walk starts from
it, and so that the TLB flush that follows leaves no TTBR0 entry behind.

Link: https://lore.kernel.org/all/20260920193650.3373435-26-pasha.tatashin@soleen.com/ [1]
Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
 arch/arm64/kernel/cpu_preserve.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/kernel/cpu_preserve.c b/arch/arm64/kernel/cpu_preserve.c
index f1b7e41b003ee..41d7ef989592a 100644
--- a/arch/arm64/kernel/cpu_preserve.c
+++ b/arch/arm64/kernel/cpu_preserve.c
@@ -270,6 +270,13 @@ void __cpu_preserved_text arch_cpu_preserved_park_init(int cpu)
 		pgd_pa = READ_ONCE(arm64_caretaker_pgd_pa);
 	}
 
+	/*
+	 * Nothing uses TTBR0 while the CPU is parked.  Turn its walks off
+	 * before clearing it, so that no speculative walk reads physical
+	 * address 0 as a table and the TLB flush below leaves no TTBR0 entry.
+	 */
+	sysreg_clear_set(tcr_el1, 0, TCR_EPD0_MASK);
+	isb();
 	write_sysreg(0, ttbr0_el1);
 	if (pgd_pa)
 		write_sysreg(pgd_pa, ttbr1_el1);
-- 
2.47.3

