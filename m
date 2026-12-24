Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116366;
	b=KtbFjE48UD8Hs/TpIoQWu8826OOUs1SnYbzSmWUOdQxuUKrKa/H3MGkUhbyXKFNnZit1
	 Y+Y/SCzh4a3u3+sP65uOtGpMsiOWgjRWtveXS1k8jQR6kaEau8rLKPqaCH8vs5YgE1uTD
	 Kw82CIRe2bBh3k08wuNL5HnLOMTgiNRWtvhCVaKQyUnSbEy/ljvs2qaZVQNPvlX2IYOH0
	 z0GJ20C5JUmHU/dTsgdZ/AuEmrWUo8frW1SLh0w86A1MWqwtgAhHI8T3JohrVVhvHhaRd
	 jQtmvEaq9FiUOJMHiudCVWruA/BoMlXVtH20ir+N8HHoUExevwWLNVRTPCpednhEfFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116366;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Gohn8exKp7mSqlLGbtPu7z8KBfZACTVyBfAd1gRTRqk=;
	b=O9zIcFgJJtRRNcG5hYIFKMfSjFnH7mOI56qYv7TLjAvhPD2AIofa5zEOKBH/5GNf0+I6
	 DNbHxVuVGq9rgQwXkuBPqNc/rASH8CoNjAxC/Z4mCa08CrU8SVIXx23ba8zV6uNRKaYXd
	 8cXMZ7taSgtq0nDH/kkiWo1i6+Cw8oFP73Pwt2FS55lYrlzQu7J6Lgz8U/HHKFFHCiyj9
	 jgMF3tydrvk21CNZn+k94Cuar/HVugtPMpgtmfSCKmt9YrXzkv41T+sjNBP2R4xdnWjUq
	 dIgwbd6bEyDX/lZynqYDlFSlSDEOwK8ourPVIS+HD1GDEOGqUQw/NnLUq7vHhJ/WNAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=JkAIPwmy;
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BEC4606A31A
	for <liveupdate@lists.linux.dev>; Thu, 24 Dec 2026 12:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BEC4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=JkAIPwmy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116365; x=1829652365;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Gohn8exKp7mSqlLGbtPu7z8KBfZACTVyBfAd1gRTRqk=;
  b=JkAIPwmyzbVMcW4yD5kZtFe8ByPcesvMs4zk+jD4osK8v0p2KPr7qNXO
   ooTQ72NvjCXTRCL5xQy4gdJ6lAL1X7CGFk8R721wlj0f2duah3CszqpO+
   y2hj9T9arpHNBmgjQXQeK27NqGyDSZt9h1CBGtiJtGqbPjhVEdaDmC1SQ
   xxAqEmbqBpEf1WmQDMyK0S4ZjjV/X4HHabudLI37nhXObyV245XJ+aGkM
   4RbxqxYgVmhfDejMBt6j+5GSy3XwKS0vTLv4BkGGyGOntOP/7KFVQdmDM
   qs2rWqDmxqvubauJGq2xs63x3riBVkrbdvrpGqEo1aWc0h3aHYU0fFEp4
   Q==;
X-CSE-ConnectionGUID: 3ITXTZ40TGiHL88EiHEXWQ==
X-CSE-MsgGUID: ZQbrVOIYQdegsr3g58LZSA==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37703125"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:46:03 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:28677]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.62.218:2525] with esmtp (Farcaster)
 id da8101cd-7355-4f4d-858e-8e9d53513d54; Thu, 24 Dec 2026 12:46:02 +0000 (UTC)
X-Farcaster-Flow-ID: da8101cd-7355-4f4d-858e-8e9d53513d54
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:46:02 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:46:00 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 10/13] liveupdate: cpu_preserve: Free the previous kernel's CPU memory
Date: Thu, 24 Dec 2026 12:41:29 +0000
Message-ID: <20261224124132.27270-11-ddinoiu@amazon.de>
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

After a live update kexec that preserves a CPU, the previous kernel's
page tables, preserved text and data, and FLB record stay reserved for
as long as the next kernel runs. cpu_preserve_early_init() [1] takes a
reference to the incoming FLB with liveupdate_flb_get_incoming() and
never puts it, so the FLB finish, which frees that memory, never runs.

Put the reference at boot, right after the FLB is retrieved. LUO holds
one reference per CPU file, so the FLB finish runs with the last CPU
file. It frees the memory only once no CPU of the previous kernel may
still run from it, that is once cpu_preserved_incoming.mask is empty:
a CPU leaves that mask when its CPU file takes it back. A CPU that does
not stop keeps the memory reserved, and the FLB finish names it.

A CPU that firmware does not report off does not count as stopped: on
arm64, arch_cpu_preserved_wait_dead() returns the error of cpu_kill()
instead of dropping it.

Link: https://lore.kernel.org/all/20260920193650.3373435-16-pasha.tatashin@soleen.com/ [1]
Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
 arch/arm64/kernel/cpu_preserve.c |  5 ++-
 include/linux/cpu_preserve.h     |  6 ++-
 kernel/liveupdate/cpu_preserve.c | 63 +++++++++++++++++++++++++-------
 3 files changed, 56 insertions(+), 18 deletions(-)

diff --git a/arch/arm64/kernel/cpu_preserve.c b/arch/arm64/kernel/cpu_preserve.c
index db25844e65264..5242646558daf 100644
--- a/arch/arm64/kernel/cpu_preserve.c
+++ b/arch/arm64/kernel/cpu_preserve.c
@@ -368,12 +368,13 @@ void __cpu_preserved_text arch_cpu_preserved_park_finish(int cpu)
 	}
 }
 
-void arch_cpu_preserved_wait_dead(int cpu)
+int arch_cpu_preserved_wait_dead(int cpu)
 {
 	const struct cpu_operations *ops = get_cpu_ops(cpu);
 
 	if (ops && ops->cpu_kill)
-		ops->cpu_kill(cpu);
+		return ops->cpu_kill(cpu);
+	return 0;
 }
 
 /*
diff --git a/include/linux/cpu_preserve.h b/include/linux/cpu_preserve.h
index 4fa29292793d4..2a7298b9f7cb1 100644
--- a/include/linux/cpu_preserve.h
+++ b/include/linux/cpu_preserve.h
@@ -227,8 +227,10 @@ void arch_cpu_preserved_dcache_inval(unsigned long start, unsigned long end);
  * Architecture backend hook to wait for a CPU to be fully stopped.
  *
  * Executed in normal text context during CPU teardown.
+ *
+ * Return: 0 once @cpu is stopped, or a negative error if it may still run.
  */
-void arch_cpu_preserved_wait_dead(int cpu);
+int arch_cpu_preserved_wait_dead(int cpu);
 
 struct page;
 
@@ -423,7 +425,7 @@ static inline void arch_cpu_preserved_dcache_clean(unsigned long start,
 						   unsigned long end) {}
 static inline void arch_cpu_preserved_dcache_inval(unsigned long start,
 						   unsigned long end) {}
-static inline void arch_cpu_preserved_wait_dead(int cpu) {}
+static inline int arch_cpu_preserved_wait_dead(int cpu) { return 0; }
 static inline phys_addr_t cpu_preserved_get_pgd(int cpu) { return 0; }
 static inline int arch_cpu_preserved_setup_buffer(struct page *text_page,
 						  unsigned int text_nr_pages,
diff --git a/kernel/liveupdate/cpu_preserve.c b/kernel/liveupdate/cpu_preserve.c
index 4b661db413fb4..cc6349fdd4417 100644
--- a/kernel/liveupdate/cpu_preserve.c
+++ b/kernel/liveupdate/cpu_preserve.c
@@ -1043,9 +1043,10 @@ EXPORT_SYMBOL_GPL(cpu_preserved_set_workload_context);
  * low-power wait state.  Once %CPU_PRESERVED_DEAD is observed, invokes
  * arch_cpu_preserved_wait_dead() to wait for final hardware teardown.
  *
- * Return: 0 on success, -ENODEV if @cpu has no preserved state block, or
+ * Return: 0 on success, -ENODEV if @cpu has no preserved state block,
  *         -ETIMEDOUT if @cpu did not reach %CPU_PRESERVED_DEAD within
- *         %CPU_WAIT_DEAD_TIMEOUT_US microseconds.
+ *         %CPU_WAIT_DEAD_TIMEOUT_US microseconds, or the error of
+ *         arch_cpu_preserved_wait_dead() if @cpu may still run after it.
  */
 static int cpu_wait_dead(int cpu)
 {
@@ -1057,10 +1058,8 @@ static int cpu_wait_dead(int cpu)
 
 	for (i = 0; i < CPU_WAIT_DEAD_TIMEOUT_US / CPU_WAIT_DEAD_STEP_US; i++) {
 		cpu_preserved_inval(ser);
-		if (READ_ONCE(ser->workload) == CPU_PRESERVED_DEAD) {
-			arch_cpu_preserved_wait_dead(cpu);
-			return 0;
-		}
+		if (READ_ONCE(ser->workload) == CPU_PRESERVED_DEAD)
+			return arch_cpu_preserved_wait_dead(cpu);
 		if (i % CPU_WAIT_DEAD_KICK_STEPS == 0)
 			arch_cpu_preserved_kick(cpu);
 		udelay(CPU_WAIT_DEAD_STEP_US);
@@ -1379,14 +1378,17 @@ static int cpu_preserve(unsigned int cpu)
  *
  * Signals the CPU to exit the parking loop, cleans up preserved stack memory,
  * and restores the core to host scheduling via standard add_cpu().
+ *
+ * Return: 0 once @cpu has left its park loop, or if it was not preserved, or
+ * the error of cpu_wait_dead() if it did not stop.
  */
-static void cpu_unpreserve(unsigned int cpu)
+static int cpu_unpreserve(unsigned int cpu)
 {
 	int ret;
 
 	scoped_guard(mutex, &cpu_preserved_lock) {
 		if (!cpu_is_preserved(cpu))
-			return;
+			return 0;
 
 		cpu_signal_exit(cpu);
 		arch_cpu_preserved_kick(cpu);
@@ -1399,12 +1401,13 @@ static void cpu_unpreserve(unsigned int cpu)
 	 * here would stall every other preservation operation and every sysfs
 	 * reader for the entire window.
 	 */
-	if (cpu_wait_dead(cpu))
-		return;
+	ret = cpu_wait_dead(cpu);
+	if (ret)
+		return ret;
 
 	scoped_guard(mutex, &cpu_preserved_lock) {
 		if (!cpu_is_preserved(cpu))
-			return;
+			return 0;
 
 		__cpu_unpreserve_locked(cpu);
 	}
@@ -1413,6 +1416,7 @@ static void cpu_unpreserve(unsigned int cpu)
 	if (ret < 0)
 		pr_err("Failed to bring unpreserved cpu %u back online: %d\n",
 		       cpu, ret);
+	return 0;
 }
 
 /*
@@ -1621,6 +1625,26 @@ static int cpu_preserved_flb_retrieve(struct liveupdate_flb_op_args *argp)
 	return 0;
 }
 
+/*
+ * Report each CPU of the previous kernel that may still run from the memory it
+ * handed over: one this kernel keeps preserved, until cpu_unpreserve() takes
+ * it back.  Return true if there is one.
+ */
+static bool cpu_preserved_in_any_left(void)
+{
+	bool left = false;
+	int cpu;
+
+	lockdep_assert_held(&cpu_preserved_lock);
+
+	for_each_cpu(cpu, &cpu_preserved_incoming.mask) {
+		pr_err("CPU%d of the previous kernel may still run, keeping its CPU memory\n",
+		       cpu);
+		left = true;
+	}
+	return left;
+}
+
 static void cpu_preserved_flb_finish(struct liveupdate_flb_op_args *argp)
 {
 	struct cpu_preserved_as_ser *trans_as;
@@ -1631,6 +1655,12 @@ static void cpu_preserved_flb_finish(struct liveupdate_flb_op_args *argp)
 
 	ser = argp->obj;
 
+	/* A CPU of the previous kernel may still run from this memory. */
+	scoped_guard(mutex, &cpu_preserved_lock) {
+		if (cpu_preserved_in_any_left())
+			return;
+	}
+
 	trans_as = KHOSER_LOAD_PTR(ser->transition_as);
 	if (trans_as)
 		cpu_preserved_as_destroy(cpu_preserved_as_adopt(trans_as));
@@ -1826,7 +1856,9 @@ static void cpu_preserve_finish(struct liveupdate_file_op_args *args)
 	if (args->retrieve_status <= 0)
 		cpu_preserve_restore_incoming_cpu(args->session, fser);
 
-	cpu_unpreserve(fser->cpu);
+	if (cpu_unpreserve(fser->cpu))
+		pr_err("CPU%u did not stop, keeping the previous kernel's CPU memory\n",
+		       fser->cpu);
 
 	kho_restore_free(fser);
 }
@@ -1918,8 +1950,11 @@ static int __init cpu_preserve_early_init(void)
 	}
 
 	/* Retrieve incoming preserved CPUs before secondary CPU bringup */
-	if (liveupdate_enabled())
-		liveupdate_flb_get_incoming(&cpu_preserved_flb, &obj);
+	if (liveupdate_enabled() &&
+	    !liveupdate_flb_get_incoming(&cpu_preserved_flb, &obj)) {
+		/* LUO keeps the FLB until the last CPU file is finished. */
+		liveupdate_flb_put_incoming(&cpu_preserved_flb);
+	}
 
 	register_reboot_notifier(&cpu_preserve_reboot_nb);
 
-- 
2.47.3

