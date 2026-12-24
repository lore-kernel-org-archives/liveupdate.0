Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.162.73.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116410;
	b=p1noqYO+CgRGBvkr2JhCjmZecWVwZqIQ0oaUVbNPTUZJ/TKeBL98XYv5UbRM6HG0HXue
	 alInoUJ4hOFIuTJr1fqbbHZIAjgtq2CSl/MFgtcju2lW4R+EG3IYpPo4NLJ1oLYKUepfU
	 UNCvjAma01VyvhjGhQ9sg4J70dbPsGuIWwHx6gnZ6kqoOOZroui7SP2a6Bza24W0LBUwu
	 A+bvfhiCHZnRm+kL5H/wFp0omANZXyYs11faGBUds75VQNv9wP1vpXaR7hNu5XM5JImSe
	 i4QWJ75MDdO9EK12x+Xro1rl96e9Cdujt98m8EjHSLw/6qQAug8mj4tuiANFDBtNdVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116410;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=f3Beu3XOev0Ov1WyxDcC3Am0tmxKk+9kBzIAJ+4OvKg=;
	b=AyDOjMgveOStrxi414LzQo+6LR6EHchafv6rsiHOCI/xsQBZJFyGD2CMsa2BPfeSmmIi
	 4Xr19Tp2/i2Pseu778BAhacjkrFeANbgH7pt8mF/oWx/TxtE+osCwJgmStYz8G2L5rtro
	 f6VtkNCT1prEiln3ogI07auiySidqhs/y45FjKiRQjdMoJYeUqeBE87JgDdonRxzDHy72
	 UJRtW86wLwDLj8V2b9gcPkra9sagcY6+H9ez+DMhS1NjObdpKG8utrjHNUAI2P1y4rzhb
	 WDScrcLKRqmt0jJ4O2Soh2OsjoKqrAjl5nXCoAwuDe9TeYgYSHJye1eRt5/OF1T2AFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=tMTgkoqV;
	arc=none smtp.remote-ip=35.162.73.231
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.162.73.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670B6606A31A
	for <liveupdate@lists.linux.dev>; Thu, 24 Dec 2026 12:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=tMTgkoqV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116410; x=1829652410;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=f3Beu3XOev0Ov1WyxDcC3Am0tmxKk+9kBzIAJ+4OvKg=;
  b=tMTgkoqVOO7YBs2U6zpJKXFYbb9T3Yw/uAtv3jsNSQDL3z8O48bUixvw
   1GiilQr4nC6wKJzpXRCkX3fsOZpJr8/SpnfzJ8KbmS4G6iSubrTJuz7tx
   lpbO3MYXZ1qvPwwqtWLBLfxao/zocju616+HOY0mfUnuZOsjI/Ym7GWfX
   yD2KKXruvnTT4xbrTj+bLU52vWr/gcUEK19GjEUQDnIeVTZFbQxbzOMPx
   RRRcdhs5PVVDmwayW/iPj+pnkFhVOnUlyWTNFOPIh17IIQtFrcbPOdyHJ
   I+6rB2hA7KnOtbYjorW9WiuNyGI0PMLnB/PnfJ8NBrUNJzy94FgiVlUkE
   Q==;
X-CSE-ConnectionGUID: D/ExeLtlRkWKMjvaeYT2fw==
X-CSE-MsgGUID: jWK6zLdkQwSKrYkUvevgCQ==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37715196"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:46:50 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:22129]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.62.218:2525] with esmtp (Farcaster)
 id d4154c70-4f9e-4773-9611-f0b5eabbe253; Thu, 24 Dec 2026 12:46:49 +0000 (UTC)
X-Farcaster-Flow-ID: d4154c70-4f9e-4773-9611-f0b5eabbe253
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:46:49 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:46:47 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 12/13] liveupdate: cpu_preserve: Take back parked CPUs cooperatively at boot
Date: Thu, 24 Dec 2026 12:41:31 +0000
Message-ID: <20261224124132.27270-13-ddinoiu@amazon.de>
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
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

After a live update kexec, the next kernel keeps a parked CPU hidden
until userspace finishes its CPU file, and only then brings it back
through PSCI CPU_OFF and CPU_ON. Until then the CPU is unusable, even
when it only waits in its park loop.

Release the CPUs that wait for it at boot instead. When hiding the
CPUs, check which ones are eligible for a cooperative release: present
CPUs that read PARKED and have CAP_COOP set. These CPUs stay present
and are marked for the cooperative release, which takes them out of the
preserved CPU masks. Every other preserved CPU is hidden.

When a released CPU does not come online within the five seconds that
__cpu_up() waits, it goes through the recall. If it did not take the
release yet, it is marked as preserved again and hidden, so that its
CPU file takes it back through firmware. A CPU that took the release
and still did not come online is left as it is.

Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
 kernel/liveupdate/Kconfig        |   9 ++-
 kernel/liveupdate/cpu_preserve.c | 134 +++++++++++++++++++++++--------
 2 files changed, 106 insertions(+), 37 deletions(-)

diff --git a/kernel/liveupdate/Kconfig b/kernel/liveupdate/Kconfig
index b35743619b541..00327adb50b3a 100644
--- a/kernel/liveupdate/Kconfig
+++ b/kernel/liveupdate/Kconfig
@@ -121,8 +121,13 @@ config LIVEUPDATE_CPU
 	  Its execution context, state, and necessary page tables are handed
 	  over across the kexec transition using the KHO
 	  framework. The incoming kernel detects preserved cores during early
-	  boot and avoids bringing them up during smp_init(), keeping them
-	  isolated and running their assigned workloads.
+	  boot. When a core waits in its park loop, has run no workload there,
+	  and the outgoing kernel prepared it for cooperative kexec, smp_init()
+	  takes it back without calling firmware. The incoming kernel avoids
+	  bringing up every other preserved core during smp_init(), keeping it
+	  isolated and running its assigned workload until userspace finishes
+	  its CPU file. When a core has another logical number in the incoming
+	  kernel, that kernel takes none of them back.
 
 	  This capability is a core building block for live-updating virtual
 	  machine hosts (e.g. Caretaker/OrphanVM) without pausing or
diff --git a/kernel/liveupdate/cpu_preserve.c b/kernel/liveupdate/cpu_preserve.c
index b26fc4e1de949..d91b46a090168 100644
--- a/kernel/liveupdate/cpu_preserve.c
+++ b/kernel/liveupdate/cpu_preserve.c
@@ -39,24 +39,29 @@
  *     |                     PRESERVED_PARKED                        |
  *     |          (Removed from scheduler, loops in park)            |
  *     +-------------------------------------------------------------+
- *                                    |
- *                                    | [Live Update: kexec]
- *                                    v
- *     +-------------------------------------------------------------+
- *     |                     INCOMING PRESERVED                      |
- *     |         (Parked on-core, skipped in secondary boot)         |
- *     |       (State restored upon session retrieve; stays running) |
- *     +-------------------------------------------------------------+
- *                                    |
- *                                    | unpreserve / finish (via LUO session)
- *                                    v
- *     +-------------------------------------------------------------+
- *     |                          OFFLINE                            |
- *     |            (Park loop exited, architecturally idle)         |
- *     +-------------------------------------------------------------+
- *                                    |
- *                                    | automatic add_cpu()
- *                                    v
+ *                  |                                   |
+ *                  | [Live Update: kexec]              | unpreserve (via LUO fd)
+ *                  v                                   |
+ *     +---------------------------+                    |
+ *     |    INCOMING PRESERVED     |                    |
+ *     |  (Parked on-core or in a  |                    |
+ *     |  workload, found at boot) |                    |
+ *     +---------------------------+                    |
+ *        |                   |                         |
+ *        | park loop,        | other: skipped in       |
+ *        | cooperative:      | secondary boot, state   |
+ *        | released by       | restored on retrieve,   |
+ *        | smp_init()        | stays running until     |
+ *        |                   | unpreserve / finish     |
+ *        |                   | (via LUO session)       |
+ *        |                   v                         v
+ *        |    +------------------------------------------------+
+ *        |    |                    OFFLINE                     |
+ *        |    |   (Park loop exited, architecturally idle)     |
+ *        |    +------------------------------------------------+
+ *        |                             |
+ *        |                             | automatic add_cpu()
+ *        v                             v
  *     +-------------------------------------------------------------+
  *     |                          ONLINE                             |
  *     |                (Rejoined host scheduling)                   |
@@ -80,14 +85,20 @@
  *
  * 4. **Incoming boot:** During early boot, the incoming kernel restores the
  *    preserved CPU mask from the KHO FLB before secondary SMP bringup and
- *    skips bringing preserved cores online, maintaining isolation.
+ *    releases the preserved cores that wait in their park loop for
+ *    cooperative kexec during that bringup, without firmware.  It skips
+ *    bringing the other preserved cores online, maintaining isolation.  If
+ *    a core has a different logical number, it takes none of them back.
  *
  * 5. **Retrieval and unpreservation:** When userspace retrieves the session in
  *    the incoming kernel, it receives the open ``preserve`` file descriptor.
- *    Retrieving the session reconnects the descriptors and restores on-core session
- *    state while keeping the core running. Finalizing the session (``finish``)
- *    or closing the fd unpreserves the CPU, signaling the core to exit the
- *    parking loop and automatically restoring it online via add_cpu().
+ *    For a CPU that the incoming kernel kept preserved, retrieving the file
+ *    asks a workload on it to return to the park loop while keeping the core
+ *    running, and finishing the session (``finish``) unpreserves the CPU,
+ *    signaling the core to exit the parking loop and automatically restoring
+ *    it online via add_cpu().  A CPU taken back at boot is online already.
+ *    In the kernel that preserved the CPU, closing the LUO session before
+ *    the kexec unpreserves the CPU the same way.
  *
  * Architecture Requirements
  * =========================
@@ -157,6 +168,13 @@
  * cpu_preserved_should_exit() says so.  A CPU that waits in its park loop and
  * has seen no workload command since it got there also accepts the cooperative
  * kexec command on a system where that can work, see cpu_preserved_park_loop().
+ *
+ * A CPU that runs a workload when the kernel is replaced keeps running it in
+ * the next kernel, which keeps the CPU preserved until userspace finishes the
+ * CPU's file.  Retrieving the file asks the workload to return to the park
+ * loop, and finishing it turns the CPU off and starts it again through
+ * firmware.  When the next kernel refuses the handover, it can do neither,
+ * and leaves the CPU as it is.  No workload in this tree crosses a kexec.
  */
 
 #define pr_fmt(fmt) "cpu_preserve: " fmt
@@ -1533,6 +1551,18 @@ bool cpu_preserved_coop_recall(unsigned int cpu)
 	return true;
 }
 
+/*
+ * Boot may release cooperatively a present CPU that waits in its park
+ * loop, reading %CPU_PRESERVED_PARKED with %CPU_PRESERVED_CAP_COOP, when
+ * @coop is set.
+ */
+static bool cpu_preserved_coop_can_release(bool coop, bool present, u32 word,
+					   u32 caps)
+{
+	return coop && present && word == CPU_PRESERVED_PARKED &&
+	       (caps & CPU_PRESERVED_CAP_COOP);
+}
+
 /*
  * FLB Ops for Preserved CPUs
  */
@@ -1587,7 +1617,10 @@ static void cpu_preserved_flb_unpreserve(struct liveupdate_flb_op_args *argp)
 static int cpu_preserved_flb_retrieve(struct liveupdate_flb_op_args *argp)
 {
 	struct cpu_preserved_global_ser *ser;
-	struct cpu_preserved_pcpu_ser *pcpus;
+	struct cpu_preserved_pcpu_ser *pcpus, *mb;
+	bool coop;
+	u32 word, caps;
+	unsigned int nr_coop = 0;
 	u64 nr_bits;
 	int cpu;
 
@@ -1595,6 +1628,7 @@ static int cpu_preserved_flb_retrieve(struct liveupdate_flb_op_args *argp)
 		return -EINVAL;
 
 	ser = phys_to_virt(argp->data);
+	coop = ser->flags & CPU_PRESERVED_GLOBAL_COOP;
 	arch_cpu_preserved_early_init();
 
 	/*
@@ -1640,11 +1674,31 @@ static int cpu_preserved_flb_retrieve(struct liveupdate_flb_op_args *argp)
 		WRITE_ONCE(cpu_preserved_pcpus_va, pcpus);
 		cpu_preserved_clean(&cpu_preserved_pcpus_va);
 	}
+
+	/*
+	 * Leave a CPU that waits for cooperative kexec preserved and present,
+	 * for smp_init() to release it, see cpu_preserved_coop_release().
+	 * Hide every other one.
+	 */
+	for_each_cpu(cpu, &cpu_preserved_incoming.mask) {
+		mb = &pcpus[cpu];
+		/* The CPU stores its caps before it reports PARKED. */
+		word = smp_load_acquire(&mb->workload);
+		caps = READ_ONCE(mb->caps);
+		if (!cpu_preserved_coop_can_release(coop, cpu_present(cpu),
+						    word, caps)) {
+			set_cpu_present(cpu, false);
+			continue;
+		}
+		per_cpu(cpu_preserved_coop_ser, cpu) = mb;
+		cpumask_set_cpu(cpu, &cpu_preserved_coop_ready);
+		nr_coop++;
+	}
 	cpu_preserved_clean(&cpu_preserved_mask);
-	for_each_cpu(cpu, &cpu_preserved_mask)
-		set_cpu_present(cpu, false);
 	mutex_unlock(&cpu_preserved_lock);
 
+	if (nr_coop)
+		pr_info("cooperative kexec releases %u parked CPUs\n", nr_coop);
 	cpu_preserved_in_taken = true;
 	argp->obj = ser;
 	return 0;
@@ -1878,9 +1932,12 @@ static int cpu_preserve_retrieve(struct liveupdate_file_op_args *args)
 		return PTR_ERR(file);
 
 	args->file = file;
-	cpu_preserve_restore_incoming_cpu(args->session, fser);
-	cpu_preserved_detach_workload(fser->cpu);
 
+	/* One taken back cooperatively at boot is online already. */
+	if (cpu_preserved_is_incoming(fser->cpu)) {
+		cpu_preserve_restore_incoming_cpu(args->session, fser);
+		cpu_preserved_detach_workload(fser->cpu);
+	}
 	return 0;
 }
 
@@ -1898,13 +1955,20 @@ static void cpu_preserve_finish(struct liveupdate_file_op_args *args)
 		return;
 	}
 
-	if (args->retrieve_status <= 0)
-		cpu_preserve_restore_incoming_cpu(args->session, fser);
-
-	if (cpu_unpreserve(fser->cpu))
-		pr_err("CPU%u did not stop, keeping the previous kernel's CPU memory\n",
-		       fser->cpu);
-
+	/*
+	 * A CPU kept preserved at boot is taken back here.  Every other CPU of
+	 * the handover was released at boot, and left the stack the previous
+	 * kernel gave it: free that stack.
+	 */
+	if (cpu_preserved_is_incoming(fser->cpu)) {
+		if (args->retrieve_status <= 0)
+			cpu_preserve_restore_incoming_cpu(args->session, fser);
+		if (cpu_unpreserve(fser->cpu))
+			pr_err("CPU%u did not stop, keeping the previous kernel's CPU memory\n",
+			       fser->cpu);
+	} else if (fser->stack_pa) {
+		kho_restore_free(phys_to_virt(fser->stack_pa));
+	}
 	kho_restore_free(fser);
 }
 
-- 
2.47.3

