Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273023;
	b=aU4QRvk8RzWAC3/mm5YtjtWI+gcz5gjsBXa8gWueU6bW55k9Sj++zJoddRK+QSyuSKVL
	 PAnjBL5PaXWAmdnM/MsH0sISQg6dLwvT+6QD56cplIVOVr91bMdCjUzI1kSouvlJn+tNB
	 YW4D8Z6tLOlzpuGv14T3TaXuPstgfedFocHF0/i4Xss7UHAqxa5OJS2OQyT0hHc5dow8l
	 Hp4jl51aY/JWrK7DW9cbT5qsLZC6S9ma0WTfcL4IYeK5LqxPpDVHOVKI86e8Ycqy6Req/
	 B1TlFOMxDIteX1Bv88pHHwpFeXPZP2EfdZabfnIsHsB/kBNK4nGM/ESOJH6DpRJclIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ojSvtrbhfvdBbU7kCvemjwubH1w++r7GQrxAXYnLwMI=;
	b=W6jh+hoD/CG8RuY4wgN8rK7I2eWeg477nZzI997Ai4Ut1THlW49hiBiNegYNNKFrJfth
	 eiMLiVLrUpzm9feEtzM0HP5mXcz4zX1qtc8Xrt5SAx7l2KsYiCisUmtoOgIXFYUNFli8+
	 j5ktnCBWCaxrLLdIhiHx3JFWsdtl06VRfovS59tjf1mwB8xn/HRfhwbThQtZu1AEcwZqj
	 Q1X+OR1QPIzEjJmMTdirmpgEFL53jrzBS3WxdedVQfJXCZi3SzRDXPN7vZ65y8XbEPE6c
	 gqGRpcoHYMMQCuKN6njugG3rCcW9YUtc3i7m7mWIUWMzmXeeexE9wBnYAFf+X/F37Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CyAGYxTs;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B4E606A6BD
	for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 18:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B4E606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CyAGYxTs
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71c7a86f81bso816918eaf.3
        for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 10:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273021; x=1797877821; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ojSvtrbhfvdBbU7kCvemjwubH1w++r7GQrxAXYnLwMI=;
        b=CyAGYxTs98wyjR1RBkdLnnUd5FQFqyJ5o+Au7dc4EjBrbrHPPxOzR4hsqg9YN/Ww7M
         U5Cyf0ARZ4mAsotmlQqVQbw9cW9AhCzVhuyJbBwWdWAJXuYt6Qw+o2+FS71n9rBUToUn
         McGGeQ47DU0aZH8fMrRdmqQdO1QkkV8QnpZZ5+mtRKmr9zU5WR/e4GJwXOqd0ALPFHI/
         CfvfoZ6ftNbwimt8aEDFkN95qiPqDjkqsg3dr69kapqxEy8KWoC0Bq5XGoJ11zHCJmiW
         3Ef+qwtuhH9bsKnrwWGbq3heplQbfPgegN4tbAjQp3F/lKPz679rhUy9qR7dJqVFzKWh
         k8Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273021; x=1797877821;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ojSvtrbhfvdBbU7kCvemjwubH1w++r7GQrxAXYnLwMI=;
        b=pW7+g2s6Yjr3ujeByMnE3E+XGJK8xwXWRsPQJ7jGefh2J3bztz8gmETKnDoUTc8psI
         VvpJAvnugI5XpzU1EbyExZd0s1va1BPVWT30yqcoGCCXyeWTl82l3TWwSMmYdb7Ot99N
         mK9BUqJajV9NReXtCuXY5el2vbNDqmM9LPbsRRdTuaV9tDHpR7yvxeLYMiJaoFpVwQUU
         qvYNtljvs2tbiZHg0ikTKapXeM6wDDZAPvDKIGuJQXGo9H4LfLT1dEaJOzllBPjpTNaf
         Ed277Tl1oAzKP8yfJMxSIzYeTmFPkIr4pNczYkVDax2fobmALvGS3VxbxfjEHA/WhpsB
         2gOQ==
X-Forwarded-Encrypted: i=1; AL+hErFqDeluXZ9YLixKsaHhaBskuYGOGqtidYf8RaYpJ5hWgSD/oIgBT9Sv6pKXTduxLIXB24OwUTFw6E38@lists.linux.dev
X-Gm-Message-State: APuU4Z/fkKBV8FYabU6An9bd+8zj0A0ewjJaB6GcIWCpOQgTWccMVOCl
	JxM6hxY7FLOpuVYVcO20ss62+Mn3/WozqrC28E3FE2x2o/g6h/HOvyOWJS4xWFQtg9UDsilxzoJ
	oa1MC4X7Wohd2bw==
X-Received: from japv23.prod.google.com ([2002:a02:cbb7:0:b0:60b:77aa:12a3])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:3084:b0:71a:cf47:2b68 with SMTP id 006d021491bc7-71c5fb50e51mr6688955eaf.20.1797273021396;
 Mon, 14 Dec 2026 10:30:21 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:23 +0000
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
Message-ID: <20261214182938.3188494-5-dmatlack@google.com>
Subject: [PATCH v2 04/18] selftests/liveupdate: Support building the kexec
 tests against nolibc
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

Add a NOLIBC=1 mode to the liveupdate selftests Makefile, which builds
the tests that run across kexec, and the init process that runs them in
vmtest.sh's VMs, as static binaries against nolibc.

vmtest.sh builds these binaries with its own compiler invocations
today, and this mode will let it use the Makefile instead. The
liveupdate test is not built in this mode since it uses the kselftest
harness, which requires libc. make clean removes the binaries of both
modes.

Build with -fno-stack-protector in this mode, since nolibc does not set
up the thread pointer that the stack protector reads its canary from.
With compilers that enable the stack protector by default, e.g. on
Ubuntu, the binaries would otherwise crash.

Fix two warnings in init.c that show up now that it is built with -Wall:
an unused variable, and status possibly being used uninitialized if
waitpid() fails.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/Makefile | 16 ++++++++++++++++
 tools/testing/selftests/liveupdate/init.c   |  4 ++--
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
index 31517a07f531..98982cd236a4 100644
--- a/tools/testing/selftests/liveupdate/Makefile
+++ b/tools/testing/selftests/liveupdate/Makefile
@@ -1,6 +1,13 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
+# With NOLIBC=1, build the tests that run across kexec, and the init process
+# that runs them, as static binaries against nolibc. vmtest.sh uses this to
+# build the initrds for its VMs.
+ifeq ($(NOLIBC),)
 TEST_GEN_PROGS += liveupdate
+else
+TEST_GEN_FILES += init
+endif
 
 TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
 TEST_GEN_PROGS_EXTENDED += luo_multi_session
@@ -12,6 +19,12 @@ TEST_FILES += do_kexec.sh
 include ../lib.mk
 include lib/libliveupdate.mk
 
+ifneq ($(NOLIBC),)
+CFLAGS += -static -nostdlib -nostdinc -I$(top_srcdir)/tools/include/nolibc
+# nolibc does not set up the thread pointer that the stack protector
+# reads its canary from.
+CFLAGS += -fno-stack-protector
+endif
 CFLAGS += $(KHDR_INCLUDES)
 CFLAGS += -Wall -O2 -Wno-unused-function
 CFLAGS += -MD
@@ -31,4 +44,7 @@ $(TEST_GEN_PROGS) $(TEST_GEN_PROGS_EXTENDED): $(OUTPUT)/%: $(OUTPUT)/%.o $(LIBLI
 	$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) $(TARGET_ARCH) $< $(LIBLIVEUPDATE_O) $(LDLIBS) -o $@
 
 EXTRA_CLEAN += $(TEST_O)
+# Clean up the binaries of both modes regardless of NOLIBC.
+EXTRA_CLEAN += $(OUTPUT)/liveupdate $(OUTPUT)/liveupdate.o $(OUTPUT)/liveupdate.d
+EXTRA_CLEAN += $(OUTPUT)/init $(OUTPUT)/init.d
 EXTRA_CLEAN += $(TEST_DEP_FILES)
diff --git a/tools/testing/selftests/liveupdate/init.c b/tools/testing/selftests/liveupdate/init.c
index fb08bd58b9b9..824c9da2facf 100644
--- a/tools/testing/selftests/liveupdate/init.c
+++ b/tools/testing/selftests/liveupdate/init.c
@@ -115,7 +115,8 @@ static int run_test(int stage)
 		_exit(1);
 	}
 
-	waitpid(pid, &status, 0);
+	if (waitpid(pid, &status, 0) < 0)
+		return -1;
 
 	return (WIFEXITED(status) && WEXITSTATUS(status) == 0) ? 0 : -1;
 }
@@ -144,7 +145,6 @@ static int get_current_stage(void)
 int main(int argc, char *argv[])
 {
 	int current_stage;
-	int err;
 
 	if (mount_filesystems())
 		goto err_reboot;
-- 
2.56.1.987.g2ec0ab4260-goog

