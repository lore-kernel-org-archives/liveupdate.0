Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.112.246.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116311;
	b=AYhXIWe7amHZFz6rQtOjzSUth+ozpJjtKbd7LQotyKMPg2EomPTbUARprs3ra1Rqb6I2
	 2PsVmhG4yp9t/4LHV66rhRXDW+CUFZOOaGfnUs7S5vqdaKGbBwNYk35y/XdaRm2jOvCgn
	 VbzpCsZ/74eEVmplS2mrrsuvslnuCmoN3a1ey+pEHuw+E6iXWqSQxioo+cIigX5pMvNV3
	 lKr310lW1+0PYawbO05i9wJXoDSKSjcuNCVHGvwaqa1T8cTQOOds3t0eR6FE2OkOIA2St
	 XRWzz9GmVzO5Wse6zsEPzLrgIimbJ6Xw49OyzrLST5nGDi6IbTVs2MVFRHEHc6ngtVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116311;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=8lF6Ev829FA2W6O/9TNFE3fxcQmrJ3xOb3/t6egkCYg=;
	b=hzAv2xi9XfvJtytpFE2nfRUSr/SUVb9L9ThPlLdclNtfO+xBlmRZ5j+p6jn16eJZ6fxZ
	 7A3Rnzy6rPYCfYake/reGYb89fpWEmIEIQDOWmdoi05qkDNNgLyINEJ3Yb9yXZnf32Evf
	 dd6gYc+pc1NBLPmQlduwkhSN7l3NQCa47cuIYF/UiQ7Y3PqyNzQboxxDabKkyPlMXt//5
	 x/31XZZo9mzFxaj36Lz7izfiH4CUJPdXb/QS2HQ46I5UH4L5wDm72iuUc6wFqg6GAplqu
	 A6pbe6siHRAlqLg014ckDSFRYTZ9oso98t2SgZxCV4DHAwYSu/7gppTdsBFFl41ZW8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=fziv5XpZ;
	arc=none smtp.remote-ip=50.112.246.219
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com [50.112.246.219])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F24E5606A320
	for <liveupdate@lists.linux.dev>; Thu, 24 Dec 2026 12:45:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F24E5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=fziv5XpZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116310; x=1829652310;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=8lF6Ev829FA2W6O/9TNFE3fxcQmrJ3xOb3/t6egkCYg=;
  b=fziv5XpZNvKKR4sMOzeR2a/Q2YwBV6w1JSTdG/OuWHRyKZsGZM+gRX/G
   yPAOt0UpiKIPWeJalso1VOQMz28PyvxON2/Gj1SU1/hHBNq3VOnnCfbOh
   xr5cTw3kGTob1P4zxf493f9fe4vih5OQUrtIBQOIfLDud/dROCKvAxNam
   RNrSgZIB0G1fRqofQFxVmxE/ZiykAfZijgFmFaRbZKIsorkL4/WGuKkUE
   o6v1LlUftgCy6cVQ32NDEEJ5nRUw87Mqvrr1CHCzQobxOhoCnkgz50+J8
   5LE5aefOcxg8VSqxTWHlaLAo1dAOzxE0tJa5tWaFuSUtDmIF64Poq8B+n
   g==;
X-CSE-ConnectionGUID: N5iBJ14eRSaNlrMzCeDYcg==
X-CSE-MsgGUID: 4oN9wVeOQOyNivm2R+MxfQ==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37685194"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:45:08 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:22326]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.20:2525] with esmtp (Farcaster)
 id 89274481-d7e1-4491-8a51-d0056500c2f8; Thu, 24 Dec 2026 12:45:08 +0000 (UTC)
X-Farcaster-Flow-ID: 89274481-d7e1-4491-8a51-d0056500c2f8
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:45:07 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:45:05 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 08/13] liveupdate: cpu_preserve: Let the park loop enter the next kernel
Date: Thu, 24 Dec 2026 12:41:27 +0000
Message-ID: <20261224124132.27270-9-ddinoiu@amazon.de>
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

The cooperative page has no caller yet, so a parked CPU can still come
back only through firmware. Call it from the park loop.

When the kernel sets up the buffer its parked CPUs run from, it prepares
the page, once, and from then on the global record says that the CPUs it
hands over can be released cooperatively. The CPU then advertises that
it can be released this way when it reaches its park loop: it runs its
architecture setup, sets COOP in its mailbox caps, and only then reports
PARKED, so a kernel that reads PARKED also reads the capability. When
the next kernel writes the COOP command, the loop takes it by replacing
it with RELEASED, unless a recall replaced it first, cleans the mailbox
and calls arch_cpu_preserved_enter_kernel(), and the CPU enters the next
kernel. The loop reads and takes the word with acquire semantics, so
that it reads the entry address and the argument only after the command.

A workload can change CPU state that the entry into the next kernel does
not reset, and only the workload knows what it leaves behind, so each
workload should set the caps on its own transitions. No workload in this
tree does, so for now the loop drops COOP for every workload: when it
sees a WORKLOAD command, it drops COOP from its caps before it runs the
workload, and ignores the COOP command from then on: such a CPU can come
back only through firmware. On an exit command the loop clears its caps
and leaves.

Describe the workload interface in the overview of the file without the
On-Core hooks, which are not in this tree.

Suggested-by: David Woodhouse <dwmw@amazon.co.uk>
Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
 kernel/liveupdate/cpu_preserve.c | 102 +++++++++++++++++++++++++------
 1 file changed, 85 insertions(+), 17 deletions(-)

diff --git a/kernel/liveupdate/cpu_preserve.c b/kernel/liveupdate/cpu_preserve.c
index a20e0a1bc8801..d0479673776bb 100644
--- a/kernel/liveupdate/cpu_preserve.c
+++ b/kernel/liveupdate/cpu_preserve.c
@@ -72,8 +72,7 @@
  * 2. **Preservation via LUO:** Userspace opens this file and registers the fd
  *    with LUO. Preserving the file offlines the core from host scheduling,
  *    migrates its interrupts and tasks, and transitions the CPU from online
- *    into the parked state (cpu_preserved_park()). Preservation integrates with
- *    the On-Core framework (oncore_session_add_cpu()).
+ *    into the parked state (cpu_preserved_park()).
  *
  * 3. **KHO and memory preservation:** The parking loop, dedicated preserved
  *    CPU stacks, runtime execution buffers outside Scratch memory, and
@@ -152,16 +151,12 @@
  * Workload Integration
  * ====================
  *
- * Physical cores preserved across live update execute payloads managed by the
- * On-Core execution framework. CPU preservation integrates directly with On-Core
- * session lifecycle:
- *
- * - On-Core assigns jobs to preserved cores via cpu_preserved_attach_workload().
- * - When a CPU file is preserved or unpreserved, oncore_session_add_cpu() and
- *   oncore_session_remove_cpu() update the session CPU bitmap.
- * - At kexec handover, oncore_session_get_ser() serializes the session state into
- *   the preserved CPU file descriptor, and oncore_session_restore() reconstructs
- *   the session in the incoming kernel.
+ * A parked CPU runs at most one workload at a time, attached with
+ * cpu_preserved_attach_workload() and removed with
+ * cpu_preserved_detach_workload().  The workload returns to the park loop when
+ * cpu_preserved_should_exit() says so.  A CPU that waits in its park loop and
+ * has seen no workload command since it got there also accepts the cooperative
+ * kexec command on a system where that can work, see cpu_preserved_park_loop().
  */
 
 #define pr_fmt(fmt) "cpu_preserve: " fmt
@@ -217,6 +212,14 @@ static struct cpu_preserved_state cpu_preserved_outgoing;
 static cpumask_t cpu_preserved_mask __cpu_preserved_data;
 static struct cpu_preserved_pcpu_ser *cpu_preserved_pcpus_va __cpu_preserved_data;
 static struct cpu_preserved_pcpu *cpu_preserved_host_pcpus_va __cpu_preserved_data;
+
+/*
+ * The caps a CPU stores in its mailbox when it starts to wait in its park loop.
+ * cpu_preserved_init_runtime_buffer() adds %CPU_PRESERVED_CAP_COOP, and the
+ * global record then says so, once the architecture has prepared the entry
+ * into the next kernel.
+ */
+static u32 cpu_preserved_loop_caps __cpu_preserved_data;
 static struct cpu_preserved_global_ser *cpu_preserved_global_ser;
 
 static struct page *cpu_preserved_text_pages;
@@ -268,6 +271,9 @@ static void cpu_preserved_sync_global_ser(void)
 	KHOSER_STORE_PTR(ser->pcpus_runtime, cpu_preserved_outgoing.pcpus_ser);
 	KHOSER_STORE_PTR(ser->transition_as,
 			 cpu_preserved_transition_as ? cpu_preserved_transition_as->ser : NULL);
+	ser->flags = 0;
+	if (READ_ONCE(cpu_preserved_loop_caps) & CPU_PRESERVED_CAP_COOP)
+		ser->flags |= CPU_PRESERVED_GLOBAL_COOP;
 	cpu_preserved_clean_sz(ser,
 			       struct_size(ser, cpu_preserved_bitmap, ser->nr_cpu_words));
 }
@@ -670,6 +676,22 @@ static int cpu_preserved_init_runtime_buffer(void)
 	arch_cpu_preserved_set_transition_as(cpu_preserved_transition_as);
 
 	cpu_preserved_preserve_runtime_buffer();
+
+	/*
+	 * Let the CPUs this kernel parks enter the next kernel from their park
+	 * loop, where the architecture supports it.  Without it, a parked CPU
+	 * can come back only through firmware.
+	 */
+	scoped_guard(mutex, &cpu_preserved_as_map_lock)
+		ret = arch_cpu_preserved_coop_prepare(cpu_preserved_transition_as,
+						      cpu_preserved_get_text_pa());
+	if (!ret) {
+		cpu_preserved_loop_caps |= CPU_PRESERVED_CAP_COOP;
+		cpu_preserved_clean(&cpu_preserved_loop_caps);
+	} else if (ret != -EOPNOTSUPP) {
+		pr_warn("cannot prepare the cooperative page, parked CPUs can come back only through firmware: %d\n",
+			ret);
+	}
 	return 0;
 
 err_free:
@@ -1049,6 +1071,19 @@ static int cpu_wait_dead(int cpu)
 	return -ETIMEDOUT;
 }
 
+/*
+ * Report in the mailbox how the CPU may be used now.  The park loop stores its
+ * caps when it starts waiting and when it sees a %CPU_PRESERVED_WORKLOAD
+ * command, and zero when it leaves on %CPU_PRESERVED_EXITING or
+ * %CPU_PRESERVED_DEAD.
+ */
+static void __cpu_preserved_text
+cpu_preserved_set_caps(struct cpu_preserved_pcpu_ser *ser, u32 caps)
+{
+	WRITE_ONCE(ser->caps, caps);
+	cpu_preserved_clean(ser);
+}
+
 static void __cpu_preserved_text
 cpu_preserved_run_workload(struct cpu_preserved_pcpu_ser *ser,
 			   struct cpu_preserved_pcpu *pcpu)
@@ -1078,32 +1113,65 @@ STACK_FRAME_NON_STANDARD(cpu_preserved_run_workload);
  *
  * Core execution loop executed on the dedicated preserved stack in
  * __cpu_preserved_text.  Waits in low-power park state, dispatches attached
- * workload callbacks, and exits when the CPU is unpreserved and reclaimed.
+ * workload callbacks, enters the next kernel on %CPU_PRESERVED_COOP, and exits
+ * when the CPU is unpreserved and reclaimed.
+ *
+ * When the CPU starts to wait here, it stores cpu_preserved_loop_caps in its
+ * mailbox caps, and it reports %CPU_PRESERVED_PARKED only once it has stored
+ * them.
  */
 void __cpu_preserved_text cpu_preserved_park_loop(int cpu)
 {
 	struct cpu_preserved_pcpu_ser *ser = cpu_preserved_get_pcpu_ser(cpu);
 	struct cpu_preserved_pcpu *pcpu = cpu_preserved_get_pcpu(cpu);
+	u32 caps;
 
 	if (!ser)
 		return;
 
-	/* Leaves a command written before the CPU got here in place. */
+	arch_cpu_preserved_park_init(cpu);
+
+	cpu_preserved_inval(&cpu_preserved_loop_caps);
+	caps = READ_ONCE(cpu_preserved_loop_caps);
+	cpu_preserved_set_caps(ser, caps);
+	/* Fully ordered; leaves a command written meanwhile in place. */
 	if (cmpxchg(&ser->workload, CPU_PRESERVED_PARKING,
 		    CPU_PRESERVED_PARKED) == CPU_PRESERVED_PARKING)
 		cpu_preserved_clean(ser);
 
-	arch_cpu_preserved_park_init(cpu);
-
 	for (;;) {
 		cpu_preserved_inval(ser);
-		switch (READ_ONCE(ser->workload)) {
+		/*
+		 * Pairs with the fully ordered cmpxchg that writes
+		 * %CPU_PRESERVED_COOP, whose data the loop reads after the
+		 * word.
+		 */
+		switch (smp_load_acquire(&ser->workload)) {
 		case CPU_PRESERVED_EXITING:
 		case CPU_PRESERVED_DEAD:
+			cpu_preserved_set_caps(ser, 0);
 			return;
 		case CPU_PRESERVED_WORKLOAD:
+			/* For good: this CPU is not released cooperatively. */
+			caps &= ~CPU_PRESERVED_CAP_COOP;
+			cpu_preserved_set_caps(ser, caps);
 			cpu_preserved_run_workload(ser, pcpu);
 			break;
+		case CPU_PRESERVED_COOP:
+			/* A CPU that has seen a workload here ignores COOP. */
+			if (!(caps & CPU_PRESERVED_CAP_COOP)) {
+				arch_cpu_preserved_park_wait();
+				break;
+			}
+			/* Takes the command, unless a recall replaced it first. */
+			if (cmpxchg_acquire(&ser->workload, CPU_PRESERVED_COOP,
+					    CPU_PRESERVED_RELEASED) !=
+			    CPU_PRESERVED_COOP)
+				break;
+			/* Cleans the mailbox before this CPU turns its caches off. */
+			cpu_preserved_clean(ser);
+			arch_cpu_preserved_enter_kernel(READ_ONCE(ser->entry_pa),
+							READ_ONCE(ser->arg));
 		default:
 			arch_cpu_preserved_park_wait();
 			break;
-- 
2.47.3

