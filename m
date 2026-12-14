Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273026;
	b=dV4urwyWu0HnU5LhmCIA6ZJKTj+1Lu02eCGs8WqMRj1ErvIjEoOIOxeKWj6RHQFNzMUr
	 CFxRUt+3onm2TiSAoA9/JrjFSxQ9VakZ58cwYBViZJxravhinMT0VUBPLgiv94nn/m+zA
	 82svwvib93XW1b3bXIwdp4Uj3dYPrY2iiXgJuglLbh+p0AhPkhhbG8iRUh1bZHSCkSql2
	 FFWcN77GXIUjx8+n3HQp+nrNYa1sk570N/0wYqcZP1pDHprBM3rsNTp3e4ceHYec+/isP
	 TxcIIznD9WkIu2G+KwDSYYs/UGU+W0mZCAsCTplIVJpoRWD+1XcZIJbhnSs34dLwKXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=U5iyHeYKV5zBr4jD5AI+9dzUh/kLMIqoYpycMKlP2TU=;
	b=u6hJsUj2s3BVxD8NF4RCABWFXMhcKXrVUVd2ufsQoTLsetBh1De76B+h/tOD8WF/hMJ1
	 lGzeHSnsSl4unZ9IHiudaZfmK3YwTBhiCeQIEUcEIDcLUc8j6V/Q++GLKUnYRjK4BAJHD
	 TB1vAu+qK3go0Qaq9WF5ozEynBVhiGH/yaacOCYVeeQz7jng8bhcDsj0zso7gzmD3bREm
	 7Ip9H3rNYfeaNsm4jNiP8j+pEg3YU04K7ux1Utnq4ya2p2CfISf76ZtLHKZ8alrW/xukQ
	 U/m8ciBe1/yUnRpjrbHW2sekpF5CqDpuAlh5+drtq9MAh/POgc+BcFBKvFYgZQW0yzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PbrX89zH;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A54B60A3807
	for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 18:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A54B60A3807
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PbrX89zH
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c734afb8deso4847132b6e.1
        for <liveupdate@lists.linux.dev>; Mon, 14 Dec 2026 10:30:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273025; x=1797877825; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U5iyHeYKV5zBr4jD5AI+9dzUh/kLMIqoYpycMKlP2TU=;
        b=PbrX89zHENgpK3cSYl/ifFmwi1hnv5N8RPbWBIZhAszT2ZYJzbymia2ZXI7oEc+B9t
         pqfhpp1q0cA/sr2hEVDxzEil/DkFKNMujlZ6kDZI959wiWwvkm2/dtKvn/bqFpIp1nWW
         UE5xXvUDL/0hMbHFjy6hbKuwPTU+fu9ZQzUJ/sMv/XoCHOc6GADwDMlzbcv/BY9vjbOy
         sE6x7Oyau/Y1/qzJ9TgvArdAriw9zoOcyaU8lLAGy/oEWOsMeKLG6M2l0DtyV+9ZiwR8
         9G6WxxNz+OOU+6lfsGyRQoM30fBZgZquDO6tWJtv/AGzPzCaq9jnXPQik++l8bzd3ur+
         fdTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273025; x=1797877825;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5iyHeYKV5zBr4jD5AI+9dzUh/kLMIqoYpycMKlP2TU=;
        b=IEI2DarVzjQasINVJZHT6VyyhkYvZgzPmOTE5GGtaNrAdFUgPIanD87af7SoE0npee
         UL2Ofc8yF7SUHz0d1t8HJ1xAqkrup87bCSpxYPyL9TjKRJUX8jQEikCrGIppKJnkjEJs
         gEglszrVohw5b0Qy7PUe3OFKQzMOaxKYSEZhyIdcE9B/KmOrDA1KpTTUUmgsjeSui95c
         zJ71Zt4tu0lXUl3XqtQE5ae/FnUvki/+Br1zouP8ecahvdAFQz6EtLwdK0fwVudgVjgd
         UH3GRAtM0p6mqrEPM7VYl5iB5l+oDUnTRHbSiir7y7B9K9w5uqb9Q+nLfOS8WQTyN8ra
         eJCQ==
X-Forwarded-Encrypted: i=1; AL+hErGK2MJqS7lJPHACcnNp7RRhIGy25ykni+mr8hYJKXzvGEWFbpapQqvwdCxdAuZbz5/hvhBzg7YMV49x@lists.linux.dev
X-Gm-Message-State: APuU4Z+f1kqPcrRldxHq6s7E1Z0v360GMWKYp6P/d/veR2Vgtm6jQqSz
	qITojvdAeoBJSuAqP0RmRvbFIkVbqytm9oaK+7bJw9wWhO2+Ds+TnknHwKOVYAvCYZ2bmO+nvwV
	ZwZAR+1dOrxzu7A==
X-Received: from iofz11-n1.prod.google.com ([2002:a05:6602:850b:10b0:9ca:bcca:dd8b])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:150b:b0:71a:fb0f:810c with SMTP id 006d021491bc7-71c623d19d4mr7025128eaf.63.1797273024978;
 Mon, 14 Dec 2026 10:30:24 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:26 +0000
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
Message-ID: <20261214182938.3188494-8-dmatlack@google.com>
Subject: [PATCH v2 07/18] selftests/liveupdate: Support kernel modules in vmtest.sh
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

Add TEST_MODULES to vmtest.sh test definitions. vmtest.sh builds the
modules in the Makefile's TEST_GEN_MODS_DIR against the test kernel,
and places the listed modules at the root of both kernels' initrds,
where the test binary can load them.

The modules are built with MO= so that their build output goes into the
workspace rather than the source tree. The kernel's own modules are
built too, since external modules need Module.symvers.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 tools/testing/selftests/liveupdate/vmtest.sh | 24 ++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
index 02c16b3ecf38..3d7be794be6e 100755
--- a/tools/testing/selftests/liveupdate/vmtest.sh
+++ b/tools/testing/selftests/liveupdate/vmtest.sh
@@ -21,10 +21,13 @@ KEEP_WORKSPACE=0
 #   TEST_BINARY          Test binary to run, as named in the Makefile
 #                        (default: the test name)
 #   TEST_ARGS            Arguments for the test binary in both stages
+#   TEST_MODULES         Kernel modules to place at /<module>.ko in the
+#                        initrd, built from the Makefile's TEST_GEN_MODS_DIR
 #   TEST_QEMU_ARGS       Extra QEMU arguments
 #   TEST_TIMEOUT         Timeout for the QEMU run
 #   test_check()         Host-side check, run after the test passes in the VM
 TEST_ARGS=()
+TEST_MODULES=()
 TEST_QEMU_ARGS=()
 TEST_TIMEOUT="30s"
 
@@ -152,6 +155,11 @@ function build_kernel() {
 
 	$make_cmd "$kimage"
 	$make_cmd headers_install INSTALL_HDR_PATH="$headers_dir"
+
+	# External modules need Module.symvers
+	if [ ${#TEST_MODULES[@]} -gt 0 ]; then
+		$make_cmd modules
+	fi
 }
 
 function mkinitrd() {
@@ -161,6 +169,8 @@ function mkinitrd() {
 	local output="$workspace_dir/build"
 	local init="$output/init"
 	local test_binary="$output/$TEST_BINARY"
+	local extra_files="$workspace_dir/cpio_list_extra"
+	local module ko
 
 	# Build the test binary and the init process, from scratch since the
 	# workspace may have been used for another architecture
@@ -169,6 +179,18 @@ function mkinitrd() {
 	$make_cmd -C "$test_dir" NOLIBC=1 OUTPUT="$output" \
 		KHDR_INCLUDES="-I$headers_dir/include" "$init" "$test_binary"
 
+	# Build the test modules against the test kernel, and place the ones
+	# the test needs in both initrds
+	: > "$extra_files"
+	if [ ${#TEST_MODULES[@]} -gt 0 ]; then
+		$make_cmd -C "$test_dir" KDIR="$build_dir" MO="$output/modules" gen_mods_dir
+	fi
+	for module in "${TEST_MODULES[@]}"; do
+		ko="$output/modules/$module.ko"
+		[ -f "$ko" ] || fail "Module $module was not built"
+		echo "file /$module.ko $ko 0644 0 0" >> "$extra_files"
+	done
+
 	# init passes these to the test binary in both stages
 	echo "${TEST_ARGS[*]}" > "$workspace_dir/test_args"
 
@@ -181,6 +203,7 @@ file /init $init 0755 0 0
 file /test_binary $test_binary 0755 0 0
 file /test_args $workspace_dir/test_args 0644 0 0
 EOF
+	cat "$extra_files" >> "$workspace_dir/cpio_list_inner"
 
 	# Generate inner_initrd.cpio
 	"$build_dir/scripts/gen_init_cpio" "$workspace_dir/cpio_list_inner" > "$workspace_dir/inner_initrd.cpio"
@@ -196,6 +219,7 @@ file /test_binary $test_binary 0755 0 0
 file /test_args $workspace_dir/test_args 0644 0 0
 file /initrd.img $workspace_dir/inner_initrd.cpio 0644 0 0
 EOF
+	cat "$extra_files" >> "$workspace_dir/cpio_list"
 
 	# Generate the final initrd
 	"$build_dir/scripts/gen_init_cpio" "$workspace_dir/cpio_list" > "$initrd"
-- 
2.56.1.987.g2ec0ab4260-goog

