Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.34.181.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116120;
	b=1AG7MNPouVg8vk7PhDVsNDX69JgGay0XvIa6MkI0KVgvo6tNedk8aOPtJx3Wtrb4tCxL
	 382384R8KJJq49+vJIOPpKOvXWQeUldavKh47knuYxz9El5oAwdmJJq7ZXBDvS3Q0vTG1
	 yb4yGKtZu/i9v5SZw9aSOkcbY8Zb0SV1h6aZx6255c1MOdBLeL7DUWxbyVnyG6/7ETXvE
	 SvI5PGd/LQfg7+4MBnFv8ydvb0uAFWYQbm3Vn7+RNtLgVoDpLFkvgOA6NQYS7ifZB7iQT
	 +m0ncQ3ZNGBFFp6VHSrs27pMjKJTF7Y2x+6g/rfJexFoElGwhSv/F9s1HKRNK0yGK4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116120;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=BxHZ8AzyRmRaVPcoVdueIWgMUji1UqZLfFU48SFWYR8=;
	b=mYqd8JjjOA6GtpL1YGMqi0eUsMGTLcGPsPMR+luN71m+dpEWT6DyZf/wqYeAHvJyl8Pz
	 3gqmQwccXMV+WiLmu6t7IZbSlEMtJp9tBAiuGWr+lnu+uSGUIeG4WKlj7bSnUzz1+Gt8S
	 3rOksok3QSjJQhgAW6MG3IYoZXxz/yEznVgEO0kv/4CCHZiW9cdmv1PWcegCL85bUgxzE
	 hs8QfUbzhtA4sfTcRYfRlT3tBFgMEWic2ot7dy4YI2TQ4oAWZeHEcbz4sQ6kgB91pOGER
	 mpAAn7LP3cA8xUNIoW5H3lpHa/D4I0v/dVMbMZ3A1dL8D9NppI+a2SeW9CrlP5ZTp8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=d6fub4cV;
	arc=none smtp.remote-ip=52.34.181.151
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 503E5606A31A
	for <liveupdate@lists.linux.dev>; Thu, 24 Dec 2026 12:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 503E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=d6fub4cV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116119; x=1829652119;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=BxHZ8AzyRmRaVPcoVdueIWgMUji1UqZLfFU48SFWYR8=;
  b=d6fub4cVM86/zR3c3SisX4MS+6sBw3ZxeV8JJkoh2d9MZdm+TbRUDuVO
   utbdu2CIbLNl6UiHE03RiH/tjwf2MsIvWyxBmm6Q0Gwb00Eb/YkTWgLN5
   XDAw11Nb/vRQVwHVUesCEgHd7XLpZAkBdCy1TGEiLUrX9iDUZ+IFyoa7A
   V5AOGSzq6cQ/d95ejoy3yciIeLSK7JUwKsYTx9twownoX/F4Y8wkzsWQM
   ITrci3Q92KmEvejEIGjWtC9Y2VIfWPGIp+DySMw4m4PgNFxrSsjxRRQgT
   FqmEHj8QzfNLp5BeBH6vYRq8NnEqEda0saPJkBv2RL1YoIpWmhurq5PsO
   g==;
X-CSE-ConnectionGUID: a02ZPeTcQp6qr+2R4HK61A==
X-CSE-MsgGUID: LPgb01xbThKkEF+XIkpHSw==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37870365"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:41:57 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:26976]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id a039a380-cebd-4595-a19e-c8416bab36e9; Thu, 24 Dec 2026 12:41:56 +0000 (UTC)
X-Farcaster-Flow-ID: a039a380-cebd-4595-a19e-c8416bab36e9
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:41:56 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:41:54 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 00/13] liveupdate: cpu_preserve: Cooperative kexec for parked CPUs
Date: Thu, 24 Dec 2026 12:41:19 +0000
Message-ID: <20261224124132.27270-1-ddinoiu@amazon.de>
X-Mailer: git-send-email 2.47.3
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

CPU preservation (cpu_preserve) from the Orphaned Virtual Machines RFC
[1] parks CPUs across a live update kexec. Its users so far, the KVM
Caretaker of RFC v1 [1] and the Linux Caretaker of RFC v2 [2], keep
guests running on those CPUs, and need much more than cpu_preserve to do
so. This RFC tries to show a smaller use of cpu_preserve, which runs no
guest and changes no KVM code, so that cpu_preserve can move ahead apart
from the caretaker designs, with a new release mechanism: cooperative
kexec.

After a live update kexec, the next kernel of [1] keeps every parked CPU
hidden until userspace finishes the CPU's file. Only then does the CPU
leave its park loop through PSCI CPU_OFF, and the kernel starts it again
with CPU_ON, a round trip through firmware that costs up to 831 ms of
downtime on the machines below.

Cooperative kexec extends the park loop state machine with a new release
mechanism. At boot, the incoming kernel discovers the CPUs that can be
released cooperatively, and when smp_init() brings one of them up, sends
it the release command alongside the physical address of its secondary
entry point. The CPU leaves its park loop, turns the MMU off in the
cooperative page, and jumps to that address without going through
firmware. It enters in the same state as the CPU that runs a traditional
kexec.

The numbers below are in ms, at EL2 with RCU grace periods expedited
like the hotplug benchmark of [3], on two machines: a 192-CPU Neoverse
V3 machine and a 144-CPU machine with two Neoverse V2 sockets and a
different firmware. They are medians of 10 kexecs. On the Neoverse V3
machine, A and B ran on the base kernel 507b1167dcd8, C and CP in
another run, and each change is against the A shown.

  +-------------------+---------+---------+---------------+---------+
  |                   |    CPUs |    CPUs | first offline |  change |
  |                   | offline |      up | to all online |  from A |
  +-------------------+---------+---------+---------------+---------+
  | Neoverse V3,   A  |   485.5 |    69.7 |        1449.4 |         |
  | 191 CPUs       B  |   327.5 |    69.7 |        1290.6 |  -158.8 |
  |                C  |   333.5 |    36.4 |        1281.2 |  -168.2 |
  |                CP |   335.6 |    31.8 |        1279.5 |  -169.9 |
  +-------------------+---------+---------+---------------+---------+
  | Neoverse V2,   A  |   300.2 |   836.6 |        1205.0 |         |
  | 143 CPUs       C  |   272.6 |    49.3 |         373.9 |  -831.1 |
  +-------------------+---------+---------+---------------+---------+

  A:  traditional kexec: machine_shutdown() takes the CPUs offline
      through CPU_OFF, the next kernel starts them with CPU_ON
  B:  A with a cpu_psci_cpu_kill() that polls AFFINITY_INFO without
      sleeping [8]
  C:  this RFC, all secondary CPUs parked [4]
  CP: cooperative kexec with the parallel CPU bringup [6] of [5]

In a traditional kexec, cpu_psci_cpu_kill() sleeps up to 1 ms per CPU
when its first AFFINITY_INFO call reports the CPU still on. A busy wait
there, as in B, was proposed and dropped in review as tuned to one
firmware [7]. Cooperative kexec does not have that problem, as it does
not use firmware to confirm that a CPU is dead.

From the first CPU going offline to all CPUs online, cooperative kexec
saves 168 ms on the Neoverse V3 machine: 152 ms on offlining, and 33 ms
on onlining. The Neoverse V2 machine shows what a slower firmware costs:
CPU_ON adds 5.5 ms per CPU there, and cooperative kexec saves 831 ms,
787 ms of it on onlining.

This RFC presents cooperative kexec as a release mechanism, but it can
also be packaged as a workload. The incoming kernel would then look for
the CPUs that run the cooperative workload and release only those at
boot. Cooperative kexec can also release the CPUs of other workloads,
but those workloads would need to hand their CPUs over in a compatible
state, which this RFC does not cover. The code in this RFC is not ready
for merging, and would need to mature together with cpu_preserve itself.

The RFC has no x86 part, because cooperative kexec would not show a
benefit there today: a traditional kexec on x86 stops all secondary
CPUs at once with an IPI, while cpu_preserve parks them one by one
through CPU hotplug. That changes with CPU hotplug for a set of CPUs
in parallel, which RFC v2 [2] plans as T3.4. The patches can then be
adapted to x86 on top of the x86 support of [1].

The series applies to the next branch of the liveupdate tree,
507b1167dcd8, with the patches of [1] that it needs: 05, 11, 13-18,
21-23 and 25.

[1] https://lore.kernel.org/all/20260920193650.3373435-1-pasha.tatashin@soleen.com/
[2] https://lore.kernel.org/all/20261207040844.3940737-1-tatashin@kernel.org/
[3] https://lore.kernel.org/all/20261019011446.834487-1-pasha.tatashin@soleen.com/
[4] https://git.infradead.org/users/ddinoiu/linux.git/shortlog/refs/heads/cooperative-kexec
[5] https://lore.kernel.org/all/20261009100738.31288-1-will@kernel.org/
[6] https://git.infradead.org/users/ddinoiu/linux.git/shortlog/refs/heads/parallel-cooperative
[7] https://lore.kernel.org/all/20191016153221.GA8978@bogus/
[8] https://git.infradead.org/users/ddinoiu/linux.git/shortlog/refs/heads/kexec-without-sleep

Damian Dinoiu (13):
  liveupdate: cpu_preserve: Drop an unused include
  liveupdate: cpu_preserve: Drop the On-Core condition on CPU files
  liveupdate: cpu_preserve: Extend the mailbox for cooperative kexec
  liveupdate: cpu_preserve: Let the park loop report PARKED itself
  arm64: liveupdate: Turn off TTBR0 walks on a parked CPU
  arm64: Move turn_off_mmu into assembler.h
  arm64: liveupdate: Add the cooperative page
  liveupdate: cpu_preserve: Let the park loop enter the next kernel
  liveupdate: cpu_preserve: Release parked CPUs from boot_secondary()
  liveupdate: cpu_preserve: Free the previous kernel's CPU memory
  liveupdate: cpu_preserve: Check parked CPUs by hardware id at boot
  liveupdate: cpu_preserve: Take back parked CPUs cooperatively at boot
  selftests/liveupdate: Add a vmtest of cooperative kexec

 Documentation/liveupdate/cpu_preservation.rst |  25 +
 arch/arm64/include/asm/assembler.h            |  12 +
 arch/arm64/include/asm/cpu_preserve.h         |   8 +
 arch/arm64/kernel/cpu-reset.S                 |   5 +-
 arch/arm64/kernel/cpu_preserve.c              |  95 +++-
 arch/arm64/kernel/preserve_cpu.S              | 121 +++++
 arch/arm64/kernel/relocate_kernel.S           |   9 +-
 arch/arm64/kernel/smp.c                       |   9 +
 include/linux/cpu_preserve.h                  |  56 ++-
 include/linux/kho/abi/cpu.h                   | 105 ++--
 kernel/liveupdate/Kconfig                     |   9 +-
 kernel/liveupdate/cpu_preserve.c              | 459 +++++++++++++++---
 tools/testing/selftests/liveupdate/Makefile   |   1 +
 .../selftests/liveupdate/luo_cpu_coop.c       | 301 ++++++++++++
 .../selftests/liveupdate/run-vmtests.sh       |   1 +
 tools/testing/selftests/liveupdate/vmtest.sh  |  61 ++-
 16 files changed, 1153 insertions(+), 124 deletions(-)
 create mode 100644 tools/testing/selftests/liveupdate/luo_cpu_coop.c


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
prerequisite-patch-id: f0fe25f5761ecfe998d2a6835be824c74301ec25
prerequisite-patch-id: d1cf8d2bf19b1fd83bb4b1d359ba4745ea9bbecd
prerequisite-patch-id: e18bcd1611dc98dca9d3e2506e2a930ea8f2caaa
prerequisite-patch-id: 906872c1e101185ae78754626278caed5e2422cc
prerequisite-patch-id: 4951b6543c35d77d7ac32f7f33c68128ac10b3aa
prerequisite-patch-id: bb21ba6e960321cfd2b6ba791fbeed4a622a9d84
prerequisite-patch-id: 08864d4b1284ebdd6a4bebabe3e320e1ce3bbfb0
prerequisite-patch-id: 7f1cabd8862702ccee9ce5e8bcb91d57fff3b993
prerequisite-patch-id: a80237263953ef025b7bc78845ed120e39dd246e
prerequisite-patch-id: c3842ba1ffdaf8efd18bea4d85d04e82537a352d
prerequisite-patch-id: b5ecec3dd004a2c521e6dda8ca7b9ebe1532d319
prerequisite-patch-id: c273beacd20c00f5c5ba068c93e918fbca4cf1b3
-- 
2.47.3

