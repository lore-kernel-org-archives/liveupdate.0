Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.245.243.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116217;
	b=5i1s/Aqt5OXR6er8MWarsptP8Rw6nYKxN6wz0HeJmwMn2N/TlcF1av6jb1thEE0iy/y7
	 GMP+NdRcXErBiuM3XQuxEwIdY7uav5qnXckLm9aPbphlWFFNmN4xuSfbhHc9h3BrsC8Zm
	 eEre+J27RdN52spBBmLAghbgW7pYG3OxCKeOmplthXpOLV7u6NdWr+q/Wv4f5XwdrqY4p
	 hVFwhkQAfeuux4iIUbaRV90WBSYqDX23Xk0xylDhzKkJFKY+U9MgVqGQPwZxNX5SOHG/u
	 Xi+sEAdeehVl+xVkC1btZdUkBooh/nLexl7Pb11t/O5LZ+KpCofIYfs7KGxlcq1VrfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116217;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-Ironport-Invalid-End-Of-Message:X-IronPort-AV:Received:Received:
	 X-Farcaster-Flow-ID:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=tjI/vqMUrVP/xWaYXosbPVEQuzQSr5hru6GnfyDZ82g=;
	b=wplMJ8algPYI13GfrH+Ar6/O/5JH6ZGo2c2YrDDFRVfZtAAw0rjFrJPnAEuN37oY3sLq
	 XlOxNSLkayC1hDQ+0He10HIsYn/HBENTAVdBESQIGvjFmyxnXW5ZYHyaEtLNL4/DJco1F
	 8K6VO+KvypKmEqJ23cYX+ijXi/+TqrEvqR1bfDzu5RaF/jxDIWLdwk72bJHkW4w/VT1eW
	 6PfYZl4u755nBOinWD65SC8yaku+FfQZYIEbBS4TC7wtR10BWGkhU+NGCrZJufV8kAVCc
	 L9s5joP4/VlBI+nfs26OFoSEJPuF7XMI/ivYarhUC5JunvFeqWdqCf+sJBG+0f7oJlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=nfLodzxD;
	arc=none smtp.remote-ip=44.245.243.92
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C34606A31A
	for <liveupdate@lists.linux.dev>; Thu, 24 Dec 2026 12:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06C34606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=nfLodzxD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116217; x=1829652217;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=tjI/vqMUrVP/xWaYXosbPVEQuzQSr5hru6GnfyDZ82g=;
  b=nfLodzxDnumzmzrhK7qxfD8AuYDOeugumXED2xiiqOrvr9Fkj1LSNamX
   gpqOBTXc6O1TB9F/iwbfZQhQs6um9S+0bCtQdwso1uJ854zRTM701qEQE
   0vqWXFKtT+VjGrsqekEOWPXG5L+0C9shWQrwx+ViLNfVj1X+WuEP8I62w
   CE9MoQAnNXTpK+XaMyRX92LE4ffSu7yBd+C/4DyFoOGCx2Ih77iiFujG3
   g4ndspTWbuxhQ4f5qBdRzSco0ZrXVDB1XA3HSytNhve74Q/ONCOWTYn3T
   n7/kbPJj52iKmrDXeZOEMCAsZe/LxPYHOaZhbr7otAiOU8Z4v8T/IOzD5
   Q==;
X-CSE-ConnectionGUID: OFEihxh/TqqC81/REVN0MQ==
X-CSE-MsgGUID: SlhCnr6QQWC2UTrX0P0Knw==
X-Ironport-Invalid-End-Of-Message: True
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37388643"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:43:34 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:21872]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.33.65:2525] with esmtp (Farcaster)
 id 15fa1d21-4a84-4fe3-9b67-d4385f9a47ed; Thu, 24 Dec 2026 12:43:33 +0000 (UTC)
X-Farcaster-Flow-ID: 15fa1d21-4a84-4fe3-9b67-d4385f9a47ed
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:43:33 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:43:31 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 04/13] liveupdate: cpu_preserve: Let the park loop report PARKED itself
Date: Thu, 24 Dec 2026 12:41:23 +0000
Message-ID: <20261224124132.27270-5-ddinoiu@amazon.de>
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
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

A command written to a CPU right after the CPU is preserved can be lost.
The mailbox reads PARKED as soon as the CPU is preserved, and CPU
hotplug treats the CPU as parked while it still runs on its way to its
park loop. The loop then first writes PARKED again, over any command
written in between, for example an attached workload. The workload never
runs, and every later attach fails with -EBUSY until a detach, as the
workload is still recorded. The PARKED stores of cpu_preserve() and of
the park loop, and the attach, come from RFC 17/46 [1].

Write PARKING when a CPU is preserved instead, so that only the loop
reports the CPU PARKED after it is preserved, and a command that needs a
parked CPU, such as an attach, fails with -EBUSY until the CPU is in its
loop. The loop replaces PARKING with PARKED, so that a command written
before it got there is respected.

Link: https://lore.kernel.org/all/20260920193650.3373435-18-pasha.tatashin@soleen.com/ [1]
Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
 kernel/liveupdate/cpu_preserve.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/kernel/liveupdate/cpu_preserve.c b/kernel/liveupdate/cpu_preserve.c
index a61f54c245c7a..a20e0a1bc8801 100644
--- a/kernel/liveupdate/cpu_preserve.c
+++ b/kernel/liveupdate/cpu_preserve.c
@@ -1088,8 +1088,10 @@ void __cpu_preserved_text cpu_preserved_park_loop(int cpu)
 	if (!ser)
 		return;
 
-	WRITE_ONCE(ser->workload, CPU_PRESERVED_PARKED);
-	cpu_preserved_clean(ser);
+	/* Leaves a command written before the CPU got here in place. */
+	if (cmpxchg(&ser->workload, CPU_PRESERVED_PARKING,
+		    CPU_PRESERVED_PARKED) == CPU_PRESERVED_PARKING)
+		cpu_preserved_clean(ser);
 
 	arch_cpu_preserved_park_init(cpu);
 
@@ -1275,7 +1277,7 @@ static int cpu_preserve(unsigned int cpu)
 
 		ser = &outgoing->pcpus_ser[cpu];
 		pcpu = &outgoing->pcpus[cpu];
-		WRITE_ONCE(ser->workload, CPU_PRESERVED_PARKED);
+		WRITE_ONCE(ser->workload, CPU_PRESERVED_PARKING);
 		ser->caps = 0;
 		ser->hwid = arch_cpu_preserved_hwid(cpu);
 		ser->entry_pa = 0;
-- 
2.47.3

