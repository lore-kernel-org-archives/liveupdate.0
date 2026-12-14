Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273037;
	b=icuwDD4uWbGrM1CWbUTavd2eHQn+BN/CPGgd2G23Hxd8JjFjNWdV9hn0FbcIfC9u38fT
	 8fLunLJBqk3OCGocMxW/EeYjyTAskTzdAoonST0yVDysgxNj/jqjSVwlQaXJLgVc+vfhm
	 L2YXnYTaZA81bEH0dQT4TcC/wVaD9Nft9Die2Jij7/weX2mvHdXT+BZDkVT/2QtQeTMNl
	 VAjxwlKBa7rR+95OR1kzqq1CgL4giA8yhY9Oqf7DpFkfbszxZ3b/6xwCwkcjFJsc0fSHi
	 YZvmwNkkPC/79NskjRyTZYMCbsDM8fjO3sV9mR2+1PeqWt1jxpEnSAXpqr8vpnEzVRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=9yGCWf2QLjCTbkYr811++oGyaNAQiuc+stLIJdyqqmc=;
	b=0eg0qUleGWiF/5U7Ystcyo4s8C1TtQDZRFpZ1T209yP+WFLQujewQNh8cfk1r2dDegby
	 3AnM7WrC3G2aLsFhu5W7hHYSUdPIN7pvBFcjE4WLz0BIKiTY5Oc4slDlRqbqfKi/BmkT3
	 OIxcispSqGSRuq7yYeA6lZcPjKI04Lsvcndgdfxq9ajIcrHR3FVcmKe6fqoZm9JRpShDZ
	 WD3wuZ8FNG6CTyoGuOwWC1/3b8PT4CfY6PrLEbpOIoz8M1Ykuk+ar815oGc/oxIa5AxGM
	 cM2bBogEBTY0Cq8J5ubu9MSpWfDjXd1UlQZO4z8ILnGlgMm+Ibfx1BxIwqweFKCIHNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cGzkBND5;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1063860A6F44
	for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 18:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1063860A6F44
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cGzkBND5
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71be335b7dfso3924470eaf.2
        for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 10:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273036; x=1797877836; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9yGCWf2QLjCTbkYr811++oGyaNAQiuc+stLIJdyqqmc=;
        b=cGzkBND5GvRwkDxjNQ3SeLBdoXGhmAdhlDYcRIptYFUIzl9orjUqE/kSSnVw+otmcD
         JO7sMPMOS4FQBwtuZB6pSh/ol5bVOJLw8lK/68KvA2Sv1wrJMIZy8meHoNUKeiPIOKu3
         rCtpGiIuA6LRtOOLgH2MxVXOrJKPQXMlCELuRlrgHYOUFgVZ/1vvGRxSAD5dby6etukk
         8shXkhCktPqFSKwd7NwbAr/ERiGQntp6p/vNWNPPdaAbmlRUSiyf6fV1q1vQq0TZvwJ6
         2buSzvpghbUxe3ZBGo0Tc31vDVQF51gtCfNcrMZXMth0YdhXRuZ70bIfsy1CU+ifM45x
         IfUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273036; x=1797877836;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9yGCWf2QLjCTbkYr811++oGyaNAQiuc+stLIJdyqqmc=;
        b=kpkvYWE26k75VZt95Utz0p9+SNGfsybviECnICS30IwuS7YIHqBlSLYPvcXCroIpGw
         7nI03M69NkHHnD+fC8cfwqKRqaX3hCLsh+aXlb0YKjtvZNCSUZegKaqvOCVHT4MpuC4D
         VGyPy10uqniLl1svXnXkRzqUYOClXMwWTw5emZPMe1nR0WFKuCRtxTqv/huaD9otI905
         wcROPvZSLqb/3BHFkQjx/j7scvmscEVokDEmIc+E4cVUz1rS4JHv3epteiJWtVCInLFW
         WD8J3ounAwoWNg8rwVTqEPXsIltNVU9oyw51k3tWyf2RIpwXMBhDEtP5pL/BIn9K8Ep2
         ARcQ==
X-Forwarded-Encrypted: i=1; AL+hErFIV9yeKLRFfai1EXg7s4zqTUvmHMIcwZF7pS9kD+0dlrQZx5+Mz2r8u1Pww+3eIA+RCRVxi17p6qK5@lists.linux.dev
X-Gm-Message-State: APuU4Z/Fqxx6cVOs8P85xSSnAUGoLundsLg7xELqgfvwOKNA7PE45cPr
	tOMGO0SXGnsxbd8UfPAaFVBFmsupgNUmhvGw5BfL4wBJjYnWyE9vc5Qyp13fWzHGjcuRDzFMJqW
	3ADxe8+8xWnfh0g==
X-Received: from ilbdx10-n1.prod.google.com ([2002:a05:6e02:420a:10b0:51e:1b8:eceb])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:205:b0:6f8:2e98:cfe3 with SMTP id 006d021491bc7-71c5f9f1058mr6897630eaf.10.1797273035788;
 Mon, 14 Dec 2026 10:30:35 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:35 +0000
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
Message-ID: <20261214182938.3188494-17-dmatlack@google.com>
Subject: [PATCH v2 16/18] selftests/liveupdate: pci: Test bus numbers with pci=hpbussize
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

Add a PCI Live Update test that boots the next kernel with
pci=hpbussize=16, which makes it reserve extra bus numbers below
hotplug bridges, such as QEMU's PCIe ports.

A next kernel that reassigns bus numbers with the same settings as the
first kernel may produce the same numbers again, which the checks in the
next kernel can't tell apart from keeping them. With hpbussize=16 the
reassigned numbers differ. The test uses the switch topology.

On x86, also pass pci=assign-busses so that the next kernel reassigns
bus numbers. The generic host bridge driver used on arm64 and riscv64
always does.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../liveupdate/pci/hpbussize.vmtest.sh          | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh b/tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh
new file mode 100644
index 000000000000..dc2af8247720
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh
@@ -0,0 +1,17 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Ask the next kernel to reserve extra bus numbers below hotplug bridges, which
+# would change the bus numbers of bridges above a preserved endpoint if they
+# were reassigned.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+pci_vmtest_preserve_below_switch
+
+# The generic host bridge driver used on arm64 and riscv64 reassigns all bus
+# numbers, but x86 must be asked to.
+if [[ "$arch" == "x86" ]]; then
+	TEST_CMDLINE_STAGE2="pci=assign-busses,hpbussize=16"
+else
+	TEST_CMDLINE_STAGE2="pci=hpbussize=16"
+fi
-- 
2.56.1.987.g2ec0ab4260-goog

