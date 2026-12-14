Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273034;
	b=gLHNmjF60aoxundw31J6qA5q12jbnDmHZ4h+VepR6uNe8nfWgV6kjTny3N8sbYPIj7CT
	 nIPFAox04wBNgUI2hviT3SjE1m3srKZR0GA/uSxoOmmPm0+S5OlDP1vYgrMHd6zpPaWLj
	 7cNxo51jHSYkypzG71kDmb7ld7b6VRYYcX33inlH/Ui91TrOCpftgIzs+uGd+sOnOtz1Q
	 4y713qGE7XwFmu8DAG7CdEvBMa6lYYI4lCUXb6cxMMbBAolJmhpK0fvCIDuP7S0C15yNw
	 s8tTLCAKJRPc1xfH+9fcv/MYmkdg1i8O5TpfnzcFjvWWeOo0vCRtLD9lZeJL0Tf6hyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jFwuyY3q8KqsoKfYJFNrYE3mj0XM5Zbnl7D2vQ8b/Ck=;
	b=BYa370F8j0N/aWEjkQrCZT5yGywZ1kEfsCzlG2KfQYhhnbMYIEJ/v1j4qUYKmaGeKTLu
	 6OSNymodrEB7r16JzJazacgeU9ic9qDK1YzuHweMy8PIL+dRna3+evxUIAXgpUz5z/5qs
	 bCmBw+nYm4onkwKtDkM3aSK3H9YIUFqOtQsAtfOYCA4mW17jxvizccqdo9n2WJji9AzdN
	 cbqnXynZCT24rJCjitZ1DT3vZ9wSJZE05J+7OFIX71zPDHaYUwLX0/MOVWTTwyF0uNLRS
	 e/HEI/GFS4vOJzjrL0YOfPh2vCr47s/vNFPaifi7YWfl6KoQZzthjZhvRZkKFDdgQVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="H/dPRW7I";
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9844560A6F43
	for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 18:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9844560A6F43
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H/dPRW7I
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71c7c96d9e7so660736eaf.3
        for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 10:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273032; x=1797877832; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jFwuyY3q8KqsoKfYJFNrYE3mj0XM5Zbnl7D2vQ8b/Ck=;
        b=H/dPRW7IYHLlckY98rK62glxQeC4J2/FFlu8LuQD2Njg0UD9cfHtxAyY3g+hn0w5Mn
         pGeYbaNT8OwMNsM9YFiiNKapwooMH6g2NQYaAgrP3josEmCVXnWBaDCTQ4214Fds4W3Z
         1ikibd5YtcJNmLuVn66CTMrNL4w9GMCACx9q1q4AcY7GrXxtCST27rHPvMrozTsAaYZ/
         08byh4r59qHX6F34UDOfo9qp2E2yPUNbW/P1nOW+kp7MvzFMXmbjYvFwEDg9BLGg6yWX
         0K7fhYJvA4TFQC+Ip08zNOTv1MgHDHzFHnoL9Ns64jzXFPnCWQM51bbpDCzYUALjIIsP
         b1mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273032; x=1797877832;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jFwuyY3q8KqsoKfYJFNrYE3mj0XM5Zbnl7D2vQ8b/Ck=;
        b=1yd447oY3TEpiA6pxLJkdIXyBXvgnJB+ks7avbyq+c9NP5vhL1eHLFb9oUD2yNjDt6
         Oh4iKqDNnv7UlUCkrpOL+XlGc8iCA3zDATOTKA9h6uvFG2UOdIcxGzjaS7Ea0BYW5InI
         I9nr7r/Fs6CXx/SvqdPv+HVAnwS3kd36p4djiYoM+ZVPrWSmw9OE1mjbeSzwO8TWlJ2K
         edMiG1eM88eMoNV68DRyqQKHULlWQRTWcy8wBJEIJ8R7oan6LcX6xAQl2+mBT2VSsKpO
         MVWcurqK+WFv1wFik7JAXhD2rus0NkFTDZHJYG9sG7F1Ng+lBao0jET89QlLPRYo4l0H
         NEpQ==
X-Forwarded-Encrypted: i=1; AL+hErGHReLU0saxvnrVQsIiN0Q5DRh+XVBi9aG0nnGs6/yK0NJmbsKQxeXjjcMSDu6PX9iWr2EGp/IEVlJK@lists.linux.dev
X-Gm-Message-State: APuU4Z8V0b+0IUT1W5j2nMxP9RMvRtMHtZ0S+3pJt168nACX7VyHqc06
	Js7ORe4Awo2cMiecBwr69SQsK3IIxaX0p+pETvJlaACjax/DRp9rlI/2lwIthRGF6Zhu0J37whv
	Gw+mnoeQyOWbtuA==
X-Received: from jaav5-n2.prod.google.com ([2002:a05:6639:1c5:20b0:622:97d:f535])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:2d0c:b0:71b:e442:ad56 with SMTP id 006d021491bc7-71c623b4655mr6095754eaf.55.1797273032232;
 Mon, 14 Dec 2026 10:30:32 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:32 +0000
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
Message-ID: <20261214182938.3188494-14-dmatlack@google.com>
Subject: [PATCH v2 13/18] selftests/liveupdate: pci: Add a test with an
 endpoint on the root bus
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

Add a PCI Live Update test that preserves an endpoint on the root bus,
i.e. with no bridges above it, next to a control endpoint on the root
bus.

QEMU reserves the routing IDs of IGB's VFs (offset 0x80, stride 2) on
the same bus as the IGB itself, so the two endpoints are placed at
devices 2 and 4 to keep their VFs' routing IDs from overlapping.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../selftests/liveupdate/pci/root_bus.vmtest.sh     | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh b/tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh
new file mode 100644
index 000000000000..ed6e3ff14b5c
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Preserve an endpoint on the root bus, i.e. with no bridges above it.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+# QEMU reserves the routing IDs of IGB's VFs (offset 0x80, stride 2) on the same
+# bus, i.e. devices 18-19 for the IGB at device 2 and 20-21 for device 4.
+pci_vmtest_add_igb igb1 pcie.0 0x2
+pci_vmtest_add_igb igb2 pcie.0 0x4
+
+pci_vmtest_preserve_endpoint 0000:00:02.0
+pci_vmtest_bind_control_endpoint 0000:00:04.0
-- 
2.56.1.987.g2ec0ab4260-goog

