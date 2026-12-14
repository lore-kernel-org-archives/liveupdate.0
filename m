Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273027;
	b=IhS59R2yRt2HeOs9RJx9mC3CXK8YT+Ri0xY4z/CMsisXEQxsDo+Es5+2e4EYkMN6G1aG
	 1bc9WGeTR02oCMYArF9FB22xwK5kdhzQBFkrAmZVQtGi/2zMXocp/zT5CizT4PT5rxKxC
	 EQsLKj4Au5zhsmlbqhJgb41muAJyBHrvcOBrQW4toNjZ2mUHs+xHDWh4Co5EY/p/GXUaa
	 B7bqaFZ/1sUKIm07+BeDfPfFIa/Z0sO5/Oo/BBLdmR6JaDHlErmSZmkS7+bGvQYAg3v3E
	 lOW3zLc+psV6Pxbk8Eua2/FoFcRtq4omFNQu9z2ENsxsHIi9jq3n0+BL2N97AFehDkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oX5TY1/kg5v+l2t1R01E8f5vEqkLUJXVaXc64+QvVaA=;
	b=JuCQBdMTB32dV12C3OKMSuLsBA+pP1/JP7dYK9PnbhBoprqwQ988JbNyIxXyqdToyUAE
	 liFr2fdMsm3Fvu0gmPhnwqDqnzBFGf1ici53K8OP8ot9ilqymn2HSjfpeJA2Ig6fvnjhQ
	 sDA2oozTmd0tEluR89vuUgQTZvePEagvxILgMm+tKrxLq8cI/KOUwstYVNeQy2ZVXTJGb
	 4vrNa0NuIftab8voM9aRph3+A8RTpfNw5z7jvk+cXV0IpYOkjsE/TbwbZBECnQfDW4f60
	 AU/w4La9LqoL00cpOx7/vS1QCAnFeqJeB0sxAFg2hb4KEq5boXIBC2yVlsml2/uz1PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A+Wj8dlD;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D57860A380C
	for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 18:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D57860A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A+Wj8dlD
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-574ae6cc614so352833b6e.1
        for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 10:30:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273026; x=1797877826; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oX5TY1/kg5v+l2t1R01E8f5vEqkLUJXVaXc64+QvVaA=;
        b=A+Wj8dlDfuZ04Wh8WDAFyyuze/wZPjUlrHt6oz4MWkEZwSLvKpoIIJ6rnnFSIBFQd7
         V/ysfuyGoZVKQhijsWnL50vhkSS0qjlQZ6ygfQaTH6yDZ/Ly2krY9Jh0qFw9sLyzrRvQ
         aX6ZcmHhxTqAoozlDSokzVCwREeuGmJ/dO4w9m5s6eynMsQkXLiMFWG9VdtN2UBwx5sq
         J7Lj5fmTkKGYrgsITNvTgQh/gyPI0nHIbgyCqSXCRX4CwadlKAW3IeoJWnj9JTX5Mhlb
         QRfek9QXlmxwq47nfMmho2wpEL0vGC5XSTMdv52x8hiXMtO2w3lh5tckzwZqzlT8/WxL
         6Llg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273026; x=1797877826;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oX5TY1/kg5v+l2t1R01E8f5vEqkLUJXVaXc64+QvVaA=;
        b=wVxv/3hd03PNdUwT39Om7MwCqOW9E+40xaZVVPDcfj7ltuLAXM7RG5aZCeBxYvnUnT
         t9Zg4kTlMIzDD9vrFE0jfqHNZXdAYU8Nuc5b3fUzlJK3JKiczkhILW0d1CErq49wetjR
         Qf3bU6Jcsgbe9+dTZYH5KQq9kokOw8On+C4Rfyk9E5Vj9+ZsVncheAu8TmORfac/LOeE
         5Eh1768uvlQSpz/2ozngVpLo5E/WL4vxZVIysOHY1Mbw7BebRM+gqLTkE1r6aP9kuYH5
         25WMjJoBueu/3OwthRyAQPG1bfC2NUNd/6YKdayx8DJBvq7m+bAzbuYrqTP2cRQWArZ2
         IKXQ==
X-Forwarded-Encrypted: i=1; AL+hErFHKzDPYbal+UeeP/+zckLiZHUTXFcl0Jv9M+pdjodmIJgLQ8vctjDjdrm4jYwyzKwKjiNjXC1Kalrv@lists.linux.dev
X-Gm-Message-State: APuU4Z+b3J7KtDcK2JYlf0N8h+X6JlyB2NreLcEvfTKexF0Lm0/9vuMx
	Ljn1fkEz7w7MbXNThRjLx84CjQmHAlRLnfD7vZodxb2ujG3ymlj3ll/jgwCnUERScGfuBJ3UooT
	JaE4EUFBuAkB/9g==
X-Received: from ilej7-n1.prod.google.com ([2002:a05:6e02:6207:10b0:54e:9334:25f5])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:16ab:b0:71c:38d4:910 with SMTP id 006d021491bc7-71c90b9de68mr724156eaf.25.1797273026172;
 Mon, 14 Dec 2026 10:30:26 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:27 +0000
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
Message-ID: <20261214182938.3188494-9-dmatlack@google.com>
Subject: [PATCH v2 08/18] selftests/liveupdate: Support a different command
 line for each kernel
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

Add TEST_CMDLINE_STAGE1 and TEST_CMDLINE_STAGE2 to vmtest.sh test
definitions, which are only passed to the first and the kexec'd kernel
respectively.

When either is set, vmtest.sh writes the kexec'd kernel's full command
line to /cmdline_stage2 in the first kernel's initrd, and init uses it
instead of the current command line. This lets tests check how the next
kernel handles preserved state that was set up under a different
configuration.

Signed-off-by: David Matlack <dmatlack@google.com>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
---
 tools/testing/selftests/liveupdate/init.c    | 33 ++++++++++++++------
 tools/testing/selftests/liveupdate/vmtest.sh | 26 ++++++++++++---
 2 files changed, 46 insertions(+), 13 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/init.c b/tools/testing/selftests/liveupdate/init.c
index bcb401295801..45abf45c206c 100644
--- a/tools/testing/selftests/liveupdate/init.c
+++ b/tools/testing/selftests/liveupdate/init.c
@@ -21,6 +21,7 @@
 #define TEST_BINARY "/test_binary"
 #define TEST_ARGS "/test_args"
 #define MAX_TEST_ARGS 32
+#define CMDLINE_STAGE2 "/cmdline_stage2"
 
 static int mount_filesystems(void)
 {
@@ -50,21 +51,22 @@ static long kexec_file_load(int kernel_fd, int initrd_fd,
 		       cmdline, flags);
 }
 
-static int kexec_load(void)
+/*
+ * Read the kexec'd kernel's command line from CMDLINE_STAGE2 if it exists, or
+ * reuse the current command line otherwise.
+ */
+static int read_cmdline_stage2(char *cmdline, size_t size)
 {
-	char cmdline[COMMAND_LINE_SIZE];
-	int kernel_fd, initrd_fd, err;
 	ssize_t len;
 	int fd;
 
-	fd = open("/proc/cmdline", O_RDONLY);
-	if (fd < 0) {
-		fprintf(stderr, "INIT: Failed to read /proc/cmdline\n");
-
+	fd = open(CMDLINE_STAGE2, O_RDONLY);
+	if (fd < 0)
+		fd = open("/proc/cmdline", O_RDONLY);
+	if (fd < 0)
 		return -1;
-	}
 
-	len = read(fd, cmdline, sizeof(cmdline) - 1);
+	len = read(fd, cmdline, size - 1);
 	close(fd);
 	if (len < 0)
 		return -1;
@@ -73,6 +75,19 @@ static int kexec_load(void)
 	if (len > 0 && cmdline[len - 1] == '\n')
 		cmdline[len - 1] = 0;
 
+	return 0;
+}
+
+static int kexec_load(void)
+{
+	char cmdline[COMMAND_LINE_SIZE];
+	int kernel_fd, initrd_fd, err;
+
+	if (read_cmdline_stage2(cmdline, sizeof(cmdline))) {
+		fprintf(stderr, "INIT: Failed to read the command line\n");
+		return -1;
+	}
+
 	strncat(cmdline, " luo_stage=2", sizeof(cmdline) - strlen(cmdline) - 1);
 
 	kernel_fd = open(KERNEL_IMAGE, O_RDONLY);
diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
index 3d7be794be6e..7ea1408d304e 100755
--- a/tools/testing/selftests/liveupdate/vmtest.sh
+++ b/tools/testing/selftests/liveupdate/vmtest.sh
@@ -24,11 +24,15 @@ KEEP_WORKSPACE=0
 #   TEST_MODULES         Kernel modules to place at /<module>.ko in the
 #                        initrd, built from the Makefile's TEST_GEN_MODS_DIR
 #   TEST_QEMU_ARGS       Extra QEMU arguments
+#   TEST_CMDLINE_STAGE1  Extra command line for the first kernel only
+#   TEST_CMDLINE_STAGE2  Extra command line for the kexec'd kernel only
 #   TEST_TIMEOUT         Timeout for the QEMU run
 #   test_check()         Host-side check, run after the test passes in the VM
 TEST_ARGS=()
 TEST_MODULES=()
 TEST_QEMU_ARGS=()
+TEST_CMDLINE_STAGE1=""
+TEST_CMDLINE_STAGE2=""
 TEST_TIMEOUT="30s"
 
 function test_check() {
@@ -166,6 +170,7 @@ function mkinitrd() {
 	local build_dir=$1
 	local kernel_path=$2
 	local make_cmd=$3
+	local cmdline_stage2=$4
 	local output="$workspace_dir/build"
 	local init="$output/init"
 	local test_binary="$output/$TEST_BINARY"
@@ -221,6 +226,13 @@ file /initrd.img $workspace_dir/inner_initrd.cpio 0644 0 0
 EOF
 	cat "$extra_files" >> "$workspace_dir/cpio_list"
 
+	# Only the first kernel needs the command line for the kexec'd kernel
+	if [ -n "$cmdline_stage2" ]; then
+		echo "$cmdline_stage2" > "$workspace_dir/cmdline_stage2"
+		echo "file /cmdline_stage2 $workspace_dir/cmdline_stage2 0644 0 0" \
+			>> "$workspace_dir/cpio_list"
+	fi
+
 	# Generate the final initrd
 	"$build_dir/scripts/gen_init_cpio" "$workspace_dir/cpio_list" > "$initrd"
 }
@@ -231,8 +243,6 @@ function run_qemu() {
 	local kernel_path=$3
 	local serial="$workspace_dir/qemu.serial"
 
-	cmdline="$cmdline liveupdate=on panic=-1"
-
 	echo "# Serial Log: $serial"
 	timeout "$TEST_TIMEOUT" \
 	$qemu_cmd -m 1G -smp 2 -no-reboot -nographic -nodefaults \
@@ -318,9 +328,17 @@ function main() {
 	build_kernel "$build_dir" "$make_cmd_build" "$KERNEL_IMAGE" "$target"
 
 	local final_kernel="$build_dir/arch/$arch/boot/$KERNEL_IMAGE"
-	mkinitrd "$build_dir" "$final_kernel" "$make_cmd"
+	local cmdline="$KERNEL_CMDLINE liveupdate=on panic=-1"
+	local cmdline_stage2=""
+
+	# By default, the kexec'd kernel reuses the first kernel's command line
+	if [ -n "$TEST_CMDLINE_STAGE1$TEST_CMDLINE_STAGE2" ]; then
+		cmdline_stage2="$cmdline $TEST_CMDLINE_STAGE2"
+	fi
+
+	mkinitrd "$build_dir" "$final_kernel" "$make_cmd" "$cmdline_stage2"
 
-	run_qemu "$QEMU_CMD" "$KERNEL_CMDLINE" "$final_kernel"
+	run_qemu "$QEMU_CMD" "$cmdline $TEST_CMDLINE_STAGE1" "$final_kernel"
 	ktap_test_pass "$test_name succeeded"
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

