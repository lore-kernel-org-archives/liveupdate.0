Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.83.148.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116263;
	b=ChVEKRnDMfFTEkKVpN/yueduogUkjquNHD8lJfsDObgaHlDqlUx9LgW0qnykMHWo3CnM
	 UXt9zO6kUFUJNLtP/U9L63mcYG+KomeGIaJ5QxtoZj9K5RqUb5JXq89QvB2Tg893iYSeK
	 LSxo9YlBZR6gDlrn68CXpkeZ5zlucJ0Cq3MGU9SbfhyMmOUPPeGVa/f3wegMhBxX7TgRu
	 LLfue/c0t1PHxLjNOxulVjoJYOI8z6QKRzsqxN2RjCrK+7daowjuDv708wxzy8LeX8Lwz
	 jCGc9+RdLWyiZsoWY0CoexWyCfKZX2dybV0Inzh3O81eYOqb5uNukrHWXesImqayKng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116263;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=NKNqVR09S+M725OTtYhdEll41x8VSYG8OA6+YoEUY0E=;
	b=HctT9w+YkUnqZxAgcT+WS5UsLE7uEqav55epblfTTssuTZDLTd1Lt8NJsbm9gDtMl+Uz
	 EDtpqa/7YmH2Hgczpd99kESy9IRE0wj6P/bp8BATuw6WqtQQXGjr7nEGQoTo3xck+/RW0
	 e0rvCCi+3NU1NQlylWJJLGlGF4l0WbBhdU3HlkAF6+ZrsZijaPy2UYIfkUQdK4u4cI1W7
	 Yj3JauGlTTyp+jZht5M/HYP3LxO7HBWXCtnTPOo4W0ijXT5qX0R/PScVaasJ0lYpUohjV
	 7mQseuKKZ5LjFFbskYWxpQleGhNBbozPqaIJwkkf8SZyhJflCR4U2VEH2cUTeAtjCSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=nAm3EKSQ;
	arc=none smtp.remote-ip=35.83.148.184
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.83.148.184])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4C1606A31A
	for <liveupdate@lists.linux.dev>; Thu, 24 Dec 2026 12:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E4C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=nAm3EKSQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116263; x=1829652263;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=NKNqVR09S+M725OTtYhdEll41x8VSYG8OA6+YoEUY0E=;
  b=nAm3EKSQpBeiKJzw/zMeSx0+RjzYRRLdhI34syHJQXAsV/j+eOMAgSJj
   K0cezcMmZKx4Y0DvzPxTD54T0QykaiWjzYeXW0Q36jyT69OaFdcU60cKn
   1Ierj+ssN5n+7VY1AnqUjYGgryEuOhr/eGejndW0QbFzQ0KA1J9DfbhBU
   rW1UXwx88MUbxO4EpATxH9PTyOnc5hRUR3inwQsr557+3aYjNrionVjHy
   1K2WQsrUzxUbud0fWhh24JzmAPaJgd7Hcd/H8GrN7k8x5VXlRfOMX8y3d
   4xbUx5wyreQ3fFapZpec+EBoyqj/HAymgTuoGMYAs+fmTCcwDUhc1++HD
   g==;
X-CSE-ConnectionGUID: 4SNUineyTdyvpxnAgBXBJQ==
X-CSE-MsgGUID: ScOds71PToyk2szVGgDo0w==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37670000"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:44:20 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:6682]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.33.65:2525] with esmtp (Farcaster)
 id 2b1a7af5-f222-4f2f-a894-8cf12ec0eb63; Thu, 24 Dec 2026 12:44:20 +0000 (UTC)
X-Farcaster-Flow-ID: 2b1a7af5-f222-4f2f-a894-8cf12ec0eb63
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:44:20 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:44:18 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 06/13] arm64: Move turn_off_mmu into assembler.h
Date: Thu, 24 Dec 2026 12:41:25 +0000
Message-ID: <20261224124132.27270-7-ddinoiu@amazon.de>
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
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

The kexec relocation code turns the MMU off with the turn_off_mmu macro
of relocate_kernel.S, and cpu_soft_restart() open-codes the same four
instructions. Move the macro into asm/assembler.h, drop its unused
second argument, and use it in cpu_soft_restart() too, so that the code
that turns the MMU off to enter a kernel has one sequence.

Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
 arch/arm64/include/asm/assembler.h  | 12 ++++++++++++
 arch/arm64/kernel/cpu-reset.S       |  5 +----
 arch/arm64/kernel/relocate_kernel.S |  9 +--------
 3 files changed, 14 insertions(+), 12 deletions(-)

diff --git a/arch/arm64/include/asm/assembler.h b/arch/arm64/include/asm/assembler.h
index 020670814bda6..b0f451492b528 100644
--- a/arch/arm64/include/asm/assembler.h
+++ b/arch/arm64/include/asm/assembler.h
@@ -643,6 +643,18 @@ alternative_else_nop_endif
 #endif
 	.endm
 
+	/*
+	 * Turn the MMU off at the current exception level, clobbering @tmp.
+	 * With HCR_EL2.E2H set, sctlr_el1 accesses SCTLR_EL2 and turns off
+	 * the EL2&0 translation regime.
+	 */
+	.macro	turn_off_mmu, tmp
+	mov_q	\tmp, INIT_SCTLR_EL1_MMU_OFF
+	pre_disable_mmu_workaround
+	msr	sctlr_el1, \tmp
+	isb
+	.endm
+
 	/*
 	 * frame_push - Push @regcount callee saved registers to the stack,
 	 *              starting at x19, as well as x29/x30, and set x29 to
diff --git a/arch/arm64/kernel/cpu-reset.S b/arch/arm64/kernel/cpu-reset.S
index c87445dde6745..45958e74d75cd 100644
--- a/arch/arm64/kernel/cpu-reset.S
+++ b/arch/arm64/kernel/cpu-reset.S
@@ -30,14 +30,11 @@
  * flat identity mapping.
  */
 SYM_TYPED_FUNC_START(cpu_soft_restart)
-	mov_q	x12, INIT_SCTLR_EL1_MMU_OFF
-	pre_disable_mmu_workaround
 	/*
 	 * either disable EL1&0 translation regime or disable EL2&0 translation
 	 * regime if HCR_EL2.E2H == 1
 	 */
-	msr	sctlr_el1, x12
-	isb
+	turn_off_mmu x12
 
 	cbz	x0, 1f				// el2_switch?
 	mov	x0, #HVC_SOFT_RESTART
diff --git a/arch/arm64/kernel/relocate_kernel.S b/arch/arm64/kernel/relocate_kernel.S
index 064db5856bba3..055efb4669ccd 100644
--- a/arch/arm64/kernel/relocate_kernel.S
+++ b/arch/arm64/kernel/relocate_kernel.S
@@ -18,13 +18,6 @@
 #include <asm/sysreg.h>
 #include <asm/virt.h>
 
-.macro turn_off_mmu tmp1, tmp2
-	mov_q   \tmp1, INIT_SCTLR_EL1_MMU_OFF
-	pre_disable_mmu_workaround
-	msr	sctlr_el1, \tmp1
-	isb
-.endm
-
 .section    ".kexec_relocate.text", "ax"
 /*
  * arm64_relocate_new_kernel - Put a 2nd stage image in place and boot it.
@@ -85,7 +78,7 @@ SYM_TYPED_FUNC_START(arm64_relocate_new_kernel)
 	ic	iallu
 	dsb	nsh
 	isb
-	turn_off_mmu x12, x13
+	turn_off_mmu x12
 
 	/* Start new image. */
 	cbz	x27, .Lel1
-- 
2.47.3

