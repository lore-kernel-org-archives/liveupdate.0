Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273038;
	b=Xby4FPfBHS95gA1k5bSVANGr0N9seL9f2aLbDH0ja9KWU7FzLdfhrAYu9zl53YcdJF4U
	 gBo3Ts3msMhSPNzLX4YrQm8XcO9ilHrtnadTxbNaNrj/3+H/7sIXUjrUg80TRzDXjcG88
	 Bl1nmkSTsyRZp1QsrQKGTTUZ3G+4TvHXjYT+M6lHkgo787R9yPDtk1q0XMMKgwkVh0wNZ
	 cDO8MSnPUdxR9Wkv2ddaYmZ07o0ohvEiINgNi8hXg49ABTMKV075AjH3Q6GaQAe4tkMPp
	 kWjkvCVcnV7UhNbaiVnrHXEvIpe8BNL+JZY2GDtP+1RhG9JLgsTgodex+Le5og/S9qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=CJCCg4SW3zIZctAXKKWsXZxumuStXip7YxrD7OY/ge8=;
	b=qVNpTGNFm+iPtJtilLmcOUldSDuAzq2ES/aSt9t6Hu1fsD4UfcAuKuK1PL6U2NBEEwRy
	 W5ugfK/8np2GY7Ct8DZubRsPRfXiG5IfOZOVAJ0EmjbgLLuyk72+uXj4QPbbqgUFsHyWv
	 HgKAOQnELJPYJKJ6qC1schWcL0hhSSvstHswB609oJ108VQlWekjQmCeFXGWBVw2z0kwb
	 LmIdfZgyQOfXo5LccOPsQuRcWoGA/O9EePKFMXmgCBSEYkSgrdCOHjuDXIHlaVxnml45P
	 1FS06111CTq2EiwWRao2K4yaJxghBQVgnO3SNxHXNEvwGRDnmIK6emCRpHhLk4PP5RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="fA/ZiXlo";
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B573606EE52
	for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 18:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B573606EE52
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fA/ZiXlo
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71d8108f7f2so62158eaf.0
        for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 10:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273037; x=1797877837; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CJCCg4SW3zIZctAXKKWsXZxumuStXip7YxrD7OY/ge8=;
        b=fA/ZiXlo8rB0tVeSErlmYIyaZdx52iYiLelTFlnVj0KtuU4e5u1iJihCBu1FstXodo
         2JjyMXpdPi1g97c0aU53E3KRoC8ws8liJtXq11jC+VyJMr9ibxNegiBbxAYb/i+6qIor
         2HDqTRB+ZxxyCYO/5EBlSfYCsQNEbcJDfKo41WWfFO/R2Er1sKbVy7BQTixFkilgXjuG
         Q5+F6RxRvS+Pi46ncdGJIxEua/b9Pmysopig5lsw1pydtzVaGCax/4lrj3N8mGt1P68p
         LFRO8ZbtpKIRGd90vSmOBCzM0mwUZhCoczDTNKG2nU1K4gdjqgo7hrLPDVaO7pqjYujV
         H10A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273037; x=1797877837;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CJCCg4SW3zIZctAXKKWsXZxumuStXip7YxrD7OY/ge8=;
        b=bD6Z4O9Wm6oKkOWOhNWQyBDjAUaBBYIRTRBWr5jXIke60pcjlAh1ENs3SwcQdbSO+5
         xqFWmUkug8EXPHlzfJ+QEsnbyr/yz7MZkeTf7rv8XlIKpmXE4r/S9pMJKdOoZZnzVx4g
         1PHiez4W1CkC3iavkkdREdWi7P7o0/rz7EBjJ9GOQIpDPeKtNM30kiDZFGwms/HvqR/0
         sgZBK7XeIYFAH3984S5auxsRGTtc3QWkG1V+uCurVl9pnjYIPhuN43mfMOYfq0mWZrsm
         vkXgi5dKnoMx1JGW8JJMygJner0ytckm2CsWqRKAR6otgwUNF3jb25DOB0fyUD8OHyJN
         ZOrQ==
X-Forwarded-Encrypted: i=1; AL+hErG240jsAvb8l168Mo7wv8Fff4+FvuksWa7RBvx1uOqhg1DzbnC5GOtwVoNAejxK2TsdTmXcbUDejB1k@lists.linux.dev
X-Gm-Message-State: APuU4Z/NfDPDizo1kqBXpmOsrBasAFraUy/qp0c8nc8fCar6rp0iz49E
	uW3kvE69WPwPrn9bAeRM1pe4Ber+41rnp3FVSS3Mk7f7xgnVFQ46nsqimTbek58XV4Cec8Jp4hZ
	vf7m5v7vbVDODPw==
X-Received: from ioid3.prod.google.com ([2002:a05:6602:1843:b0:9c7:5697:9ad7])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:60f:b0:71b:cfa4:c1c0 with SMTP id 006d021491bc7-71c623a62f2mr7243699eaf.46.1797273036993;
 Mon, 14 Dec 2026 10:30:36 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:36 +0000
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
Message-ID: <20261214182938.3188494-18-dmatlack@google.com>
Subject: [PATCH v2 17/18] selftests/liveupdate: pci: Test ARI Forwarding with pci=noari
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

Add a PCI Live Update test that boots the first kernel with pci=noari,
so that it leaves ARI Forwarding disabled on the root ports. IGB
implements ARI, so the next kernel would normally enable ARI Forwarding
on the root ports above the IGB endpoints, but it must leave it alone
on the root port above the preserved endpoint.

Add a -x option to the test so that it can also check that the next
kernel does enable ARI Forwarding on the root port above the control
endpoint, i.e. that the root port above the preserved endpoint would
have changed too if the next kernel didn't adopt its setting. Test
definitions pass it with pci_vmtest_expect_control_changes().

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../selftests/liveupdate/pci/luo_pci_test.c   | 34 ++++++++++++++++++-
 .../selftests/liveupdate/pci/noari.vmtest.sh  | 13 +++++++
 .../liveupdate/pci/pci_vmtest_lib.sh          |  7 ++++
 3 files changed, 53 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/liveupdate/pci/noari.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c b/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
index acbc8b3ba816..56cf7ac228e8 100644
--- a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
+++ b/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
@@ -10,6 +10,9 @@
  *   -p <path>        Endpoint to preserve.
  *   -c <path>        Optional. Endpoint to bind to the test driver but not
  *                    preserve.
+ *   -x <reg>[,...]   Optional. Registers that must change across the Live
+ *                    Update on bridges above the control endpoint: "ari" for
+ *                    ARI Forwarding Enable.
  *   -m <bdf>         Optional. Device whose config space is written to mark
  *                    the phases of the test in a QEMU trace of config writes.
  *
@@ -95,6 +98,7 @@ static int nr_before;
 static const char *opt_preserve = "";
 static const char *opt_control = "";
 static const char *opt_marker = "";
+static const char *opt_control_changes = "";
 
 /* strcspn(), which nolibc lacks. */
 static size_t span_until(const char *s, const char *reject)
@@ -112,7 +116,7 @@ static int parse_args(int argc, char *argv[])
 	int stage = 1;
 	int opt;
 
-	while ((opt = getopt(argc, argv, "s:p:c:m:")) != -1) {
+	while ((opt = getopt(argc, argv, "s:p:c:x:m:")) != -1) {
 		switch (opt) {
 		case 's':
 			stage = atoi(optarg);
@@ -123,6 +127,9 @@ static int parse_args(int argc, char *argv[])
 		case 'c':
 			opt_control = optarg;
 			break;
+		case 'x':
+			opt_control_changes = optarg;
+			break;
 		case 'm':
 			opt_marker = optarg;
 			break;
@@ -527,6 +534,24 @@ static uint16_t get_status(int fd, const char *bdf)
 
 static int nr_failures;
 
+/* Whether @reg is listed in -x. */
+static bool control_changes(const char *reg)
+{
+	const char *p = opt_control_changes;
+	size_t len;
+
+	while (*p) {
+		len = span_until(p, ",");
+		if (len == strlen(reg) && !strncmp(p, reg, len))
+			return true;
+		p += len;
+		if (*p == ',')
+			p++;
+	}
+
+	return false;
+}
+
 #define check(cond, fmt, ...) do {						\
 	if (!(cond)) {								\
 		ksft_print_msg("FAIL: " fmt "\n", ##__VA_ARGS__);		\
@@ -567,6 +592,13 @@ static void check_devices(const char *when, const struct pci_snapshot *taken)
 				check(!(now.command & PCI_COMMAND_MASTER),
 				      "%s: Bus Master still enabled on control device",
 				      dev->bdf);
+			if (dev->bridge && control_changes("ari")) {
+				check(dev->pcie, "%s: Not a PCIe device", dev->bdf);
+				check(!dev->pcie ||
+				      ((now.devctl2 ^ dev->devctl2) & PCI_EXP_DEVCTL2_ARI),
+				      "%s: ARI Forwarding Enable did not change (DEVCTL2 0x%04x)",
+				      dev->bdf, now.devctl2);
+			}
 			continue;
 		}
 
diff --git a/tools/testing/selftests/liveupdate/pci/noari.vmtest.sh b/tools/testing/selftests/liveupdate/pci/noari.vmtest.sh
new file mode 100644
index 000000000000..e2ad9c8ff440
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/noari.vmtest.sh
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Disable ARI in the first kernel only. IGB implements ARI, so the next kernel
+# enables ARI Forwarding on the root port above the control endpoint, but must
+# adopt it (i.e. leave it disabled) on the root port above the preserved
+# endpoint.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+pci_vmtest_preserve_below_root_port
+
+pci_vmtest_expect_control_changes ari
+TEST_CMDLINE_STAGE1="pci=noari"
diff --git a/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh b/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
index 923b5118438b..7c31f71fe045 100644
--- a/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
+++ b/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
@@ -82,6 +82,13 @@ function pci_vmtest_bind_control_endpoint() {
 	TEST_ARGS+=(-c "$1")
 }
 
+# pci_vmtest_expect_control_changes <reg>[,<reg>...]
+#   Check that <reg> changes across the Live Update on the bridges above the
+#   control endpoint. See -x in luo_pci_test.c for the registers.
+function pci_vmtest_expect_control_changes() {
+	TEST_ARGS+=(-x "$1")
+}
+
 # pci_vmtest_preserve_below_root_port
 #   Preserve an endpoint below a root port, next to a control endpoint below
 #   another root port.
-- 
2.56.1.987.g2ec0ab4260-goog

