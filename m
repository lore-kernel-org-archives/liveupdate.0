Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.34.181.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116166;
	b=FgAs8Sy+LBHfgAx9m2mt5Lrz9ovkK3VYvU0Oqc5FoD8QVbgIrs7BFh18v+ixZ3FCbR0q
	 XPvItIH+IuT/7RVRhPO7rs15hLoJ8sRaekCTM/UZQCfU6++KG+4cKtFLzziB0roWIhiW1
	 psZKL3G1FuU4gbdfS4y9liYAM+z7vZ9uzxfopglIjVFCmqzjUx7hVpiOQQEOTguRIVMCr
	 Wg1KQvJTZvAiudBUBIG1tPEaEpTCbJyjIuaTDP+TE0c/jdMoXtJk/lX/iqG3OIt0ISHI5
	 sTZgJVeu5XlP77jgVhgx30saj2+fGhvAzIao9+UX+1SSnkaXMlZkzSRqHmYueDPR+1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116166;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ObqB+ROYraLSO2jVWGCj+blSSstZY1852y4AFPqzghM=;
	b=nQ69q4iDVWvEJd0ksCMGiBLT6eSBzrjF69SdVPJOgdEHwp7AbsV+TGpV6W7c1MVzB6Pq
	 n2kmv1SePLip9lTvUs8QWB7ljkTQEVGtHjshH4sZ+bw0cZa2QQgxshnrR9p3Dh9iashkD
	 deRNYoXY4FRXwxe2VbhtOVRet9zGcSyNXRVYraB2u4lszngWhiYhcNbJZy6pYkkIe5lp6
	 swDrvQEv5q+RNyqAGjjf+MQl8JyLOaUqqdy5LKgjhqCff75P6EYdOVO3/XHM3oeQSnX2K
	 wIXbIQ4b4FED2tiwSY1ldimbNjGga1Qgesyd3UilSddINhdD6gfM9UGtgXwuDuNpqeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=rfjcCBRU;
	arc=none smtp.remote-ip=52.34.181.151
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD63C606A31A
	for <liveupdate@lists.linux.dev>; Thu, 24 Dec 2026 12:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD63C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=rfjcCBRU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116165; x=1829652165;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ObqB+ROYraLSO2jVWGCj+blSSstZY1852y4AFPqzghM=;
  b=rfjcCBRUGnMon2D6qLRqx9mNmWj3qibLpBZo1XfFLfaULZnkWEyonlDr
   dVGGhJsr9SbC8JKW1+dPIdOundVcKceDdPcPHupwx7xVmvnjBHSBKBu9U
   nzOKeR0wgvepkIgLSexSvQAF03UTMujPXKAfPV2Pqkcz5e2aJGJaRmbcV
   NK77gE4FH2u8xp4xvpgtWgcMMEFoOOuA8Xk6ySe6gtJJS6TPfVOLXhXlF
   JCjNcWaSimj/huXKX1xRPdNlafAegOLKCCkEWqBQyYUj4zcewu0vcd3z8
   3Y66Hlxx+7dJ04OwUZcXN83PAP/uaYxy5dT0wUmXJs0Hd+tHQ0P/BsfIj
   A==;
X-CSE-ConnectionGUID: oVKjve5KSveVmCWV1KSKfQ==
X-CSE-MsgGUID: ct1F79YZQH+EtJ5JFY1rjg==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37870424"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:42:45 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:24047]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.17.185:2525] with esmtp (Farcaster)
 id 3865242e-787f-4d13-8c2b-e3ec21d5e0b9; Thu, 24 Dec 2026 12:42:45 +0000 (UTC)
X-Farcaster-Flow-ID: 3865242e-787f-4d13-8c2b-e3ec21d5e0b9
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:42:44 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:42:42 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 02/13] liveupdate: cpu_preserve: Drop the On-Core condition on CPU files
Date: Thu, 24 Dec 2026 12:41:21 +0000
Message-ID: <20261224124132.27270-3-ddinoiu@amazon.de>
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
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Drop the CONFIG_LIVEUPDATE_ONCORE condition that RFC 18/46 [1] puts on
CPU files, as this series does not carry On-Core, the scheduler for
preserved workloads in [2], and the park loop does not need it. With
the condition, LUO finds no handler for a CPU file, and preserving any
CPU fails with -ENOENT.

This exposes three faults of [2] that this series does not fix: an
unpreserve that times out reports success and strands the CPU, an
offline CPU is accepted but never parks, and a reboot that is not a
kexec can free the array a concurrent preserve reads.

Link: https://lore.kernel.org/all/20260920193650.3373435-19-pasha.tatashin@soleen.com/ [1]
Link: https://lore.kernel.org/all/20260920193650.3373435-1-pasha.tatashin@soleen.com/ [2]
Co-developed-by: David Woodhouse <dwmw@amazon.co.uk>
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
 kernel/liveupdate/cpu_preserve.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/liveupdate/cpu_preserve.c b/kernel/liveupdate/cpu_preserve.c
index 74a811ec6ba2f..6d5f32927ce19 100644
--- a/kernel/liveupdate/cpu_preserve.c
+++ b/kernel/liveupdate/cpu_preserve.c
@@ -1534,7 +1534,7 @@ static bool cpu_preserve_can_preserve(struct liveupdate_file_handler *handler,
 {
 	unsigned int cpu;
 
-	return IS_ENABLED(CONFIG_LIVEUPDATE_ONCORE) && file_to_cpu(file, &cpu) == 0;
+	return file_to_cpu(file, &cpu) == 0;
 }
 
 static int cpu_preserve_preserve(struct liveupdate_file_op_args *args)
-- 
2.47.3

