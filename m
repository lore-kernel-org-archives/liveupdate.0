Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116144;
	b=TyHciUauIeKZDnAQG8AqWQv+6hv8wIOWCIn5yBM5xOfuOYQay8jF1ptBT3xVyKjEAM85
	 /P7tV85LqNicLx08TO8OsER9iJWev1hYzUZTws1291VH0hFHxXKpb2gQ1O3lDmXoOYSAi
	 hv592GC30tcbsudURCt48EhTA0EIHKC5vrdG338TeJLpEEoJvQgxL1RXSrS5qOMvYfLzO
	 WoKApCog6ssxv4xl6Lp6S4pXYK8VJ8K/jrDZkg+tOcyHxmDajRSKBH2ey9iuuUXlAG3x7
	 Rf14jUlfAzyPkVJuFf8i5WMSfRryZPHTvk1IsmKPsD+tkUdw+vQYwO8CxQ0FkCA8/ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116144;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=AFM01VatpCB5fKGPExqIaN3l6yEdByx5Rt41StBM5P0=;
	b=qnDyCWGDdypx/8zYZJ5t74lP0mmcRmelmNWj5Vwm8vFg9H6axTuka9xHvy6xKsQorchI
	 vToeF0UqA08wNl1Gvae84Qk5rENqErZTyVQY4a1ZBX7j6QLUKctaiNmpYaYYsSQgR2fn/
	 dHugLtA+VTJsOmx9IUhz3Q3A0V1Oqv5RzXph6Gx457q8JUiARLZH6EVd5xPiw94efdMkT
	 DGd63klRqCxnOW+Zan6yBSEkY7K/KFKU6BKN3r0mjrM0SA5UgGgozK7UgLDHpn6d2c3QQ
	 QNqCL4+94m3e7pZpTAIvKhOOLXEb6gOngaBapM6pi1nChYbwqLe1Mc6l1iy9k/Xa5TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=hxaNSCpu;
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104E5606A31A
	for <liveupdate@lists.linux.dev>; Thu, 24 Dec 2026 12:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 104E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=hxaNSCpu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116144; x=1829652144;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=AFM01VatpCB5fKGPExqIaN3l6yEdByx5Rt41StBM5P0=;
  b=hxaNSCpuWYVY1+y4+O8VW7jxCcNaRZXCNNhquJHNATTQWFOHKi1rRk1B
   +RxXvjKin/hS2veoA0kCtroKIz6ldAeGjP+Ri23cqafgIX+dNktI+dSj2
   rawGb4eq+m+tD6OEy5BPL5AJZjbqfQOVFfgkKWcKN4khqVLtrgAl3lLxO
   OlgSfcm873byIzisLSKus5Pc5YpPNvhIQ4j/qKMiu1bpYQ5gLMaCqXqof
   WUaYkdDJqGmgkUtryHFgscxDS76MkM1ANIqAnsVioJ4fecUblMOwGECvp
   Fpdh+OVGRJguHr3ctYx8Sxvu7zD0sg5cAeMvoUcHExBl8+u2keeqy4brG
   w==;
X-CSE-ConnectionGUID: 29FpEdc+R1mN01tCcqCxNg==
X-CSE-MsgGUID: zhIq/rUhTm6+i6qLWIC3Cg==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37837555"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:42:21 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:3821]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.20:2525] with esmtp (Farcaster)
 id 6765b5af-6cc9-44fb-8cca-01d8c28e47eb; Thu, 24 Dec 2026 12:42:21 +0000 (UTC)
X-Farcaster-Flow-ID: 6765b5af-6cc9-44fb-8cca-01d8c28e47eb
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:42:20 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:42:18 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 01/13] liveupdate: cpu_preserve: Drop an unused include
Date: Thu, 24 Dec 2026 12:41:20 +0000
Message-ID: <20261224124132.27270-2-ddinoiu@amazon.de>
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
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Drop the include of <linux/kho_block.h> that RFC 14/46 [1] adds to
cpu_preserve.c, as nothing in the file uses it. Commit 9d2b30554d36
("kho: move kho_{block,radix_tree}.h into include/linux/kho/") moved
the header, so the include breaks the build.

Link: https://lore.kernel.org/all/20260920193650.3373435-15-pasha.tatashin@soleen.com/ [1]
Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
 kernel/liveupdate/cpu_preserve.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/kernel/liveupdate/cpu_preserve.c b/kernel/liveupdate/cpu_preserve.c
index 9a039ba9e912c..74a811ec6ba2f 100644
--- a/kernel/liveupdate/cpu_preserve.c
+++ b/kernel/liveupdate/cpu_preserve.c
@@ -174,7 +174,6 @@
 #include <linux/kexec.h>
 #include <linux/kexec_handover.h>
 #include <linux/kho/abi/cpu.h>
-#include <linux/kho_block.h>
 #include <linux/liveupdate.h>
 #include <linux/mm.h>
 #include <linux/objtool.h>
-- 
2.47.3

