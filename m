Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273035;
	b=t8MiCIl8xL+A/ym4Zu7AdujbtpBOJA5Gj1RYkCC3TkMbLK6+wqn8Ww5MEOhDaoYxxtRq
	 I9n6ar5bfnUkvLUD+FclU2NYDMUKK236pH617axnItuEskojrBQ0lg75HrhOOlcEkexAF
	 RJynF91DIh8uNfIIA6s95Nzwfabcfc/aMH93pYQ4KqHvMb5m0pBTXw2RHJKynhtMbCanp
	 bMJSQIOgkg17GrYqgndUCvNi0PSi5kxjjivIoPyphiuLavEq5wxcbPQTxMLHDKOUGdOxi
	 oyJm21tUrXeSZDC4OKLvecGsSrrdaZAn45hGEHJ4VR4uf5OpOe6MElRmpBM85tt+12w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Uyqz5/4XSx70qcx7mhigLehufRz5Gw8DO8+QF0aM1zg=;
	b=K51I0e2ex2orjuv8RGYwV3iSEvJQY/TUb9hltAc+1kd2wjsJ7hN2TRCqU776gn7ErLvn
	 sNc5IcTvtFTj8sse1qTBz8eKKZTXH3jvnZNkoQAjisWSok3Gv5cADORfGHZrgFRpToN7H
	 ROGY6/ygkQxFzTUxk35An+AJhd7DLs8CsYB/osHZKkV8zeXx9FVqZKenNwG1CroAyUAGt
	 2prQaOV/4AsUGT99G0TSNXz8mK5NRQhTy73sB2w2fRIlHAHaeWLmMV7aYgf/S8ewjv7mV
	 FxGRMP0AaVWfApnzJ6L8de5azdylCFzJ03utF+VVP2xu5oOVUAEYjXu14k3Ct9ud8/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UbvjxvQZ;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5EB860A6F55
	for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 18:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5EB860A6F55
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UbvjxvQZ
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71c17d920f9so2580432eaf.2
        for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 10:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273034; x=1797877834; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uyqz5/4XSx70qcx7mhigLehufRz5Gw8DO8+QF0aM1zg=;
        b=UbvjxvQZtGAAly6McwxhCY6a7KfMnjp6WonGau8azZQR+FW4JhTY7eNpURt4vllCLI
         /nnlQRBnB/wwDNeW2rK8RG9Oumx5O3ZwCh9zLRfXy1T6hcs7p8Zaj7pwRZkDvkXlc/x+
         MDo9hS+g3rC83NQHYwIFewgx6oH6mhM+gl0ktsNsgVUoOzSpa6ZO/WDQ133hL4CYtoa2
         YFMdQ8Z45LEersmp237zDMlq1jLstpxKF+aAvSTei8UmzXa3hvwqafWHY2BKlJJ6dZZ6
         UlQdPlDj3uTBg/ufQKrD5mcoMSQRdnQsrTDmJij75M9UurWKgSY0aQXrJoyV3UEY0AFR
         4Hzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273034; x=1797877834;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uyqz5/4XSx70qcx7mhigLehufRz5Gw8DO8+QF0aM1zg=;
        b=Xmt1xdTLmLZnRNPENqMn9KciiwdFGh1OKY+H6i/qlExXNnmmuWTYPm6d4Jh5QLfywD
         FXWYT3ko7xLgGBrZi+GH6A3DZ06cZsrQcomjgc8gNJyc2Yzp2dDNACS3yrWh54hom80X
         n6Ni/Lc+s7S9A4/CIXR8bIfwpTrGbqyqcEGVO5mtgeGLu6jzXKmupLWzBWs24h9KZjvS
         vtne7pt8Sy0s0KboNYb+Q1m3NcvqNiFE6uZt1uitoIsCqoM1lOB34eyNTIfJui/in7bO
         BcdAqY44Y8jO+CFAEmUGP/2tuIKCI8copkOgC4ErLu75Nm3r5qbgD+P+UE8kwR/0PnOZ
         GvBw==
X-Forwarded-Encrypted: i=1; AL+hErG1HW+zRvUwz2e8WJ+wunMfA9z1KW4iHTnjSprLJW6ADKf8opXfeGTrPYNtJhTADKpC6gdc5H53BEMZ@lists.linux.dev
X-Gm-Message-State: APuU4Z8iVgf4UYxX6gGnE5KaOS46J3mOtz29JS9QG6wt/aRra6e/kVWL
	oEDK3afDBnwaDSUgSc/LgLHk/n/z09KzMt65gLmKs3gOjh1X8qWxhT8BpmDBCx8s9eMiEPwL+kc
	pxhze/USoRbr6Vg==
X-Received: from ilop12.prod.google.com ([2002:a05:6e02:144c:b0:524:772:9afe])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:198d:b0:71b:1c49:5f22 with SMTP id 006d021491bc7-71c623975a2mr6686383eaf.42.1797273033457;
 Mon, 14 Dec 2026 10:30:33 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:33 +0000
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
Message-ID: <20261214182938.3188494-15-dmatlack@google.com>
Subject: [PATCH v2 14/18] selftests/liveupdate: pci: Add a test with an
 endpoint below a switch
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

Add a PCI Live Update test that preserves an endpoint below a PCIe
switch, next to a control endpoint below another downstream port of the
same switch. The root port and the switch's upstream port are shared
between the preserved and the control endpoint, and so must be
preserved.

Add pci_vmtest_add_switch() to build switches, and
pci_vmtest_preserve_below_switch() to set up this test's topology, which
later tests reuse.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../liveupdate/pci/pci_vmtest_lib.sh          | 29 +++++++++++++++++++
 .../selftests/liveupdate/pci/switch.vmtest.sh |  8 +++++
 2 files changed, 37 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/switch.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh b/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
index ea373852d683..923b5118438b 100644
--- a/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
+++ b/tools/testing/selftests/liveupdate/pci/pci_vmtest_lib.sh
@@ -47,6 +47,22 @@ function pci_vmtest_add_root_port() {
 	TEST_QEMU_ARGS+=(-device "pcie-root-port,id=$1,bus=pcie.0,addr=$2,chassis=$PCI_CHASSIS")
 }
 
+# pci_vmtest_add_switch <id> <bus> <downstream_id>...
+#   Add a switch below <bus>, with one downstream port per <downstream_id>. The
+#   downstream ports are devices 0, 1, ... on the switch's internal bus.
+function pci_vmtest_add_switch() {
+	local id=$1 bus=$2 i=0 dsp
+	shift 2
+
+	TEST_QEMU_ARGS+=(-device "x3130-upstream,id=$id,bus=$bus,addr=0")
+	for dsp in "$@"; do
+		PCI_CHASSIS=$((PCI_CHASSIS + 1))
+		TEST_QEMU_ARGS+=(-device
+			"xio3130-downstream,id=$dsp,bus=$id,addr=$i,chassis=$PCI_CHASSIS,slot=0")
+		i=$((i + 1))
+	done
+}
+
 # pci_vmtest_add_igb <id> <bus> [<addr>]
 #   Add an IGB endpoint at device <addr> (default 0) on <bus>.
 function pci_vmtest_add_igb() {
@@ -79,6 +95,19 @@ function pci_vmtest_preserve_below_root_port() {
 	pci_vmtest_bind_control_endpoint 0000:00:03.0/00.0
 }
 
+# pci_vmtest_preserve_below_switch
+#   Preserve an endpoint below a switch, next to a control endpoint below
+#   another downstream port of the same switch.
+function pci_vmtest_preserve_below_switch() {
+	pci_vmtest_add_root_port rp1 0x2
+	pci_vmtest_add_switch sw1 rp1 dsp1 dsp2
+	pci_vmtest_add_igb igb1 dsp1
+	pci_vmtest_add_igb igb2 dsp2
+
+	pci_vmtest_preserve_endpoint 0000:00:02.0/00.0/00.0/00.0
+	pci_vmtest_bind_control_endpoint 0000:00:02.0/00.0/01.0/00.0
+}
+
 function test_check() {
 	python3 "$test_dir/pci/check_cfg_trace.py" \
 		--serial "$workspace_dir/qemu.serial" --trace "$PCI_TRACE"
diff --git a/tools/testing/selftests/liveupdate/pci/switch.vmtest.sh b/tools/testing/selftests/liveupdate/pci/switch.vmtest.sh
new file mode 100644
index 000000000000..9f070b0b2b31
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/switch.vmtest.sh
@@ -0,0 +1,8 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Preserve an endpoint below a switch, next to a control endpoint below another
+# downstream port of the same switch.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+pci_vmtest_preserve_below_switch
-- 
2.56.1.987.g2ec0ab4260-goog

