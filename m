Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273039;
	b=Aa0LfI9f5sLRq0D2pf91iYMGIky48si1Fl9KGbAKdCOOQjkwm8hbbfP508lArB0KLcZA
	 lOPPkct8ZDBt6vdzTjLiEwGsitus2OWrw/SNYdnSqYKpzF5/m52zBbLBEIu4jLGgzQuUx
	 ofs1AOwm1m3Tf5sAlbJm+Gwl+7+hSDB42RF0GoOMOjsBwETsOhJA3Iem3r8zEfWcQ+Qi/
	 YvlP3EcvgpCVPVZExwtjWncYk64tvA+haKDJPR3zZg+O9T+MRWgxfjOauYbmlJ3Mu2v0c
	 adWPsymXOOHysn+vmfeldzGBrhwdHDJMKOrKeZC2wMPmq1YYhA4oFMIgrDJGDY1lzbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=GEvNX5t2UvnrX065iqhfBzVNV2zpgk5A+qzGnN2k9Vc=;
	b=3U9bgLhmC3GNOcWDDURMg9GHCHE/1ea+Ptvo72DEh7C2eGiT2W30R5CgWHbN2gQEr1hY
	 B+YqQRV28d3H+F5Ubm7GtuHpERNt5aaChXgbytPDr33OwDLe7iXyBzi1IuRvhQe91SIcT
	 2wzbMuDaAwWl/tVGQIowX13dcQNIlEv5PHubJV08+3rESD62SsIRNF6PzcTBWBkKi7Zxx
	 dhW1jIpV8GYN/989wH7+LxXlKz8Gb9gvLWSfa4tl6TUSSb9E2SE04vBT24O5HnFOgu38T
	 N6qKCIQjaQUoD/kBevrkXWvYkPtVQDq/KWjXtiSg6DiY8jqAq3xmFsnPGjMwDgeWELg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ff5nv8C0;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F98606EE61
	for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 18:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F98606EE61
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ff5nv8C0
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-464fb819ac5so3334638fac.1
        for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 10:30:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273038; x=1797877838; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GEvNX5t2UvnrX065iqhfBzVNV2zpgk5A+qzGnN2k9Vc=;
        b=Ff5nv8C0qo830096hDRKVk2cp6fe86fID3Zd76ihTBzo/tDh9IKODN9I2sXbVxLmwd
         4gVp4b/hGxTn1xU52uG9myDeR7nQkz0CylNbG9rNpENlaadVfsu8GsCNNgvll78ebJd5
         jfTKp5evNgLx7vzCyOuxBypXcgBFDu+vyA2ibSSslStqany+ub637jUJ6/s/51GllfrF
         XXy4EZ2cwG80JjnaSRtLUlEP3SVINDGx+nD5lwWkNuU9EYQ4RC05Vv6a+roTk7YzxhIw
         yIPSJoE1+9Iri1o2hshdE2Vs7wCEh9Cu/3LstD8YiWEkau5NoUiUOSw5FlWKy0Ri9MPT
         ns5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273038; x=1797877838;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GEvNX5t2UvnrX065iqhfBzVNV2zpgk5A+qzGnN2k9Vc=;
        b=Qs+hsjyvS+9DPVKzjR/PbMlJpX3tI5xkf2H5lDO56bY/VUYQgMgALbouxx2V+7FHRm
         nRzLLvoCKGyYUqc6IpRCZiHfKTX6aFNyIUOGc8VdSpDFN05HiBMOhT8hpm52s+nbFKyW
         lWSGaBqPO/KFjPEr/TMiDZXwgq/LPHgvzVWAIgGVTsKW3heBZ6tzfaWqU5T/5kYyusTn
         90cOH3kVqS0PYEzV8hUbPiai0kRSlaX4/f21GZBsVn3dNdk9G/lZS5GxtgV4ZMsm5Xr3
         TQ+qXanlYctDgOkXT9V8QuNhn/wJGXuSAnUkHelmx6+YWQosO4d630oMDG3OFuOc0KAQ
         oPMw==
X-Forwarded-Encrypted: i=1; AL+hErGUrmuR317DydZhZ6puNKsVEOhPOXHy9Gj1BQqFyS/+PjsPYQUiCRtq4RiEUJDNyTZwQVaEaoClCz+H@lists.linux.dev
X-Gm-Message-State: APuU4Z+Fub8EVpEhFE0gPtecnR5dYBuqc033ULh2ZswwydmDBRrv0azK
	0pVyvvvTsTVW/LS2waH+HPehSrFwnfcvZdMFEgmE62AMcWpPb1AZvX/HK9IUyphWdAwJo/+U0Cu
	gh/u0a+bpykXqZQ==
X-Received: from jaox8.prod.google.com ([2002:a05:6638:108:b0:621:cf09:7a23])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:160f:b0:71a:f5b7:e0ce with SMTP id 006d021491bc7-71c5fb50e0bmr7315532eaf.24.1797273038128;
 Mon, 14 Dec 2026 10:30:38 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:37 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-19-dmatlack@google.com>
Subject: [PATCH v2 18/18] selftests/liveupdate: pci: Test ACS with pci=config_acs
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a PCI Live Update test that configures different ACS controls in
each kernel with pci=config_acs=. The next kernel must keep the ACS
controls of the root port above the preserved endpoint, and apply its
own to the root port above the control endpoint, which the test checks
with pci_vmtest_expect_control_changes acs.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../testing/selftests/liveupdate/pci/acs.vmtest.sh | 14 ++++++++++++++
 .../selftests/liveupdate/pci/luo_pci_test.c        | 10 ++++++++--
 2 files changed, 22 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/liveupdate/pci/acs.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/acs.vmtest.sh b/tools/testing/selftests/liveupdate/pci/acs.vmtest.sh
new file mode 100644
index 000000000000..be11f49e18a1
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/acs.vmtest.sh
@@ -0,0 +1,14 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Configure different ACS controls in each kernel. The next kernel must adopt
+# the ACS controls of bridges above a preserved endpoint, and apply its own to
+# the root port above the control endpoint.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+pci_vmtest_preserve_below_root_port
+
+# Bits, from most to least significant: DT EC UF CR RR TB SV
+pci_vmtest_expect_control_changes acs
+TEST_CMDLINE_STAGE1="pci=config_acs=xx11101@pci:0:0"
+TEST_CMDLINE_STAGE2="pci=config_acs=xx00000@pci:0:0"
diff --git a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c b/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
index 56cf7ac228e8..2aaccacb54f0 100644
--- a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
+++ b/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
@@ -11,8 +11,8 @@
  *   -c <path>        Optional. Endpoint to bind to the test driver but not
  *                    preserve.
  *   -x <reg>[,...]   Optional. Registers that must change across the Live
- *                    Update on bridges above the control endpoint: "ari" for
- *                    ARI Forwarding Enable.
+ *                    Update on bridges above the control endpoint: "acs" for
+ *                    the ACS controls, "ari" for ARI Forwarding Enable.
  *   -m <bdf>         Optional. Device whose config space is written to mark
  *                    the phases of the test in a QEMU trace of config writes.
  *
@@ -592,6 +592,12 @@ static void check_devices(const char *when, const struct pci_snapshot *taken)
 				check(!(now.command & PCI_COMMAND_MASTER),
 				      "%s: Bus Master still enabled on control device",
 				      dev->bdf);
+			if (dev->bridge && control_changes("acs")) {
+				check(dev->acs, "%s: No ACS capability", dev->bdf);
+				check(!dev->acs || now.acs_ctrl != dev->acs_ctrl,
+				      "%s: ACS controls did not change (0x%04x)",
+				      dev->bdf, now.acs_ctrl);
+			}
 			if (dev->bridge && control_changes("ari")) {
 				check(dev->pcie, "%s: Not a PCIe device", dev->bdf);
 				check(!dev->pcie ||
-- 
2.56.1.987.g2ec0ab4260-goog

