Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802896;
	b=v4zfnsqjdLWckDpdkYouGdZhregTEY3ybmH1t66MWBH6Fnk7AQg8DRvdFJTunOQlpm8j
	 YbCS/CvMtH0DYDXMDBAT3GFCGI/dkyHD8xXu4+yKRU+WM8FXvhARFBhoSuwc2envRir1H
	 7OBVdGb2otjBvSK2cdw4977R8v+iy4ePr88kAyZUnZvQtraxBJoNEWIDvDY8/JHQS+CB/
	 rej//ar7LZHlkHfLttcfyK/KaHxfK4xWMRnwwXbbJIgWKJv748Z5+2/6lIJeh8OVGykpW
	 NRtUtJF194JSiv/UQluFKrzImIzV+oj0sXGRjK/XXaq3kn5G+P6ViiAE2bpObgsMz7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=q+yZaKhaabfPq3oztV/SNTSlufFvAd5pIaDgBQMF9Lg=;
	b=YKvE9bKVKR0tnPuIHFxId4jBOBI434CvDG/WGBbfj9O1xuSwsb0CY7P8SYVOl5/U1v0X
	 mI2dVedWxItzxFCfRLh8okwuHupMewsPn0X6Y0qtI7VerTvjR5RW6V6fPHyyyMflQB0+h
	 kNcIcb2CfmZjxLYCWBeiyjHA9taZwXsn2jmxLl6MWoTGzzAv82GBCbNXslnJ7ztok25lp
	 Hrufe9/2C5tWzFOnc5B68cBZocBSd3PXb+9PG7KOlnNIZ3kiGx6lpvRtoKG39c9SH+MrG
	 Mg8CGlHKD/GH1Y0ubV0pBOBNTiL8x9iJyXDko92HUVvJ+G82ooopIpxfBQuyC5j8IrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KzJ0GWeT;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C532F606A335
	for <liveupdate@lists.linux.dev>; Sun, 20 Dec 2026 21:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C532F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KzJ0GWeT
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-49d05d51553so22925125e9.2
        for <liveupdate@lists.linux.dev>; Sun, 20 Dec 2026 13:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802894; x=1798407694; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=q+yZaKhaabfPq3oztV/SNTSlufFvAd5pIaDgBQMF9Lg=;
        b=KzJ0GWeT0pMe+S2H77n3FuLcsU3uZA0wCtWPPabwVtbVj3z26M7Nimedf76jQSiul1
         RT3AS0r8Nfa9yScNgi+TOm5LhmuM8ftnKcsObNlV8DIYcNSNxTx58VjLG16AlvJejF0+
         jFhIdk4rXZE2ukkNc6shBRn0q/ZxiB4SMSGnA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802894; x=1798407694;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q+yZaKhaabfPq3oztV/SNTSlufFvAd5pIaDgBQMF9Lg=;
        b=LS2pDeQ+k5is80R3KDVnsDAPR8lvEkARpK7+1DWmZpva0oAQX5wHm+3+FOUNlYqSu3
         Ool0a1w/jwFfCYG74/IYRcVnu9hCrkmneTyGjV8BG3AKdx/NOZ9Wjjbhejyj4dEX1TGP
         NcB6WUZDcuAfq+AXA8r+rqiDMQrUSlQ4hGNlQ8+O8ZkfGRBdVMR1wJhLLamf7H5nMj0v
         RsH4ttIHLQcYd9iIVG/t0IckZc5xGb0H35KWP8Yjp3bhBAXgp/F7e8EZnuzknPy46xKn
         W1Vrsdgwm6cou2UOL0greYkxDjaezeFwlSTLtFIhT+uCJjgWLWD6Gr3JQ7kdp1o/+RhK
         GvZA==
X-Forwarded-Encrypted: i=1; AL+hErFgoKQuz2WaWJAQsJvQ7VtAyJoZfoLMId8jlHxiK7iKZ+fWlEXhvKNtKADIR0vY/xVxaa0snnua0y8E@lists.linux.dev
X-Gm-Message-State: AB4q+uEKZIHHkVCIQdSmlDGAbbXaq3gFXKBL3Liln//ICgvzCRDXmnhf
	Hz2a65cHtE0kFIpG7TcdF5z9LPqf4M3IJ+5k2jz+7nnxXHi0QqHiNSN6ojN7LGqvZoA=
X-Gm-Gg: AZFdTZfWShmV4V/bfkMMkPtLWuELU92sNIoNizaqSdoUAP04hSj9oDFAYjtHkdi2mTF
	Flk314chk+1+8OOUqHrE1rK/fuAc/YRRG8qxqRW7kH+eXvd9G3r/PmwzWJukV77l0EFprCXj/kF
	43wUbw9pTCtkpTfSOeK/q1EfAndh2POxpMKBeICHHGdd0E6BXiKb+Ane8eB7rB+P0i9d06rbgkO
	uWhGTuxAx+5dBlvaByMeltXxHePHyqoP6uyD8JcZW10HfKg98H4KnKBDRsHF/V84saB75Seb/Kw
	NsHHK/5dn3xXV1FlEmvFq6XO2IFup5O8SVvdCLnqKGRxYnfgfcWIjVRvruOTX81/0auZRhbvbsT
	sw4vvchs/J9J66LjluVYbxBVpJGQ5Oteu37J4YIbXSQ5FvJAbR0jvkykZOxXuFW1LHXDVY4vpxx
	0k8vnRNTPhRZ3iVK+YhqblKwRtBlyPSUuk2gtySkYHsAN713Vlhd6TYKGLfM5Dxta6Si/5IMufv
	d2IgeOZGn+fAwi7d95DJ/t0xdI89hEWhT/AkBumVyhLMUNtC/CtIeGwGuRc+U2d2uU/Y683+plx
	stjYerqRbOW8mlzGl9gUlrKvc1YcbHYVc7yhgWoHJB60MIiSWUxwcfd9eUB4WvDxkXpXewOEJX1
	pimssLty1Mw5NWounLLI8RQqOyatitViREAIZi62fwOS9K6rX4KxOupYJLca6eL5z8ZNxbAxIEf
	zv3WRi9ijmt1EXwbzrY8xNoop5/AmRXwvWqDH8fDMR2AwFaf4X5P65SFlSvOFH0Lhf5E2ttKkYh
	bGG917RwlZHUjKh/kGcOj7gCiP8fRNHOIVci5S8cGo=
X-Received: by 2002:a05:600c:6217:b0:4bd:bc0a:46a7 with SMTP id 5b1f17b1804b1-4bdbc0a4700mr44155725e9.20.1797802893749;
        Sun, 20 Dec 2026 13:41:33 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e04e1sm12584470f8f.34.2026.12.20.13.41.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:31 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:29 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v3 5/8] kho: expose handover status in sysfs
Message-ID: <de00cdeb8932174206b803cdffffc7f0ca536696.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797802756.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

At Meta, our rollout needs to stop if the new kernel rejects the KHO
handover. For example, if it doesn't recognise the handover FDT's
compatible string, it can boot normally with all the preserved state
lost. LUO's incoming/state reads "none", as on a cold boot. We log
"disabling KHO revival", but our fleet collector reads procfs and sysfs
and can't rely on kernel logs from every host.

Add /sys/kernel/kho/incoming/state so the collector can tell a rejected
handover from an ordinary boot. "revived" means the kernel accepted the
handover and completed the preserved memory map walk. LUO reports the
outcome of restoring sessions separately.

The state starts as "none". kho_populate() sets it to "failed" as soon
as it is called, and kho_memory_init() only sets it to "revived" once
the preserved memory has been reserved, so the error paths in between
don't need to touch it.

KHO has no sysfs directory yet, so this adds /sys/kernel/kho in its own
file, kho_sysfs.c. It is set up separately from kho_init(), because
kho_init() returns early when KHO is disabled, and a rejected handover
still needs to be reported then.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-kernel-kho    | 11 ++++
 .../ABI/testing/sysfs-kernel-liveupdate       |  3 ++
 Documentation/admin-guide/mm/kho.rst          |  8 +++
 MAINTAINERS                                   |  1 +
 kernel/liveupdate/Makefile                    |  3 +-
 kernel/liveupdate/kho_core.c                  | 16 ++++++
 kernel/liveupdate/kho_internal.h              |  8 +++
 kernel/liveupdate/kho_sysfs.c                 | 54 +++++++++++++++++++
 8 files changed, 103 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
 create mode 100644 kernel/liveupdate/kho_sysfs.c

diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
new file mode 100644
index 000000000000..f485c8fd994a
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -0,0 +1,11 @@
+What:		/sys/kernel/kho/incoming/state
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Status of the incoming KHO handover:
+
+		"none"     No handover was passed to this kernel.
+		"revived"  The kernel accepted the handover and completed
+		           the walk of its preserved memory map.
+		"failed"   The kernel rejected the handover.
+Users:		system monitoring
diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 1f9facc38bd8..886e8a8e155c 100644
--- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
+++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
@@ -19,6 +19,9 @@ Description:	read only
 		"deserialized"  The sessions can be retrieved.
 		"failed"        Deserialization failed. Opening
 		                /dev/liveupdate returns -EIO.
+
+		See /sys/kernel/kho/incoming/state for the status of
+		the underlying KHO handover.
 Users:		system monitoring
 
 What:		/sys/kernel/liveupdate/incoming/sessions/count
diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
index 2535606a0d27..51ecf29599b8 100644
--- a/Documentation/admin-guide/mm/kho.rst
+++ b/Documentation/admin-guide/mm/kho.rst
@@ -94,6 +94,14 @@ At scale, correlating crashes to the previous kernel version enables
 faster root cause analysis when issues only occur in specific kernel
 transition scenarios.
 
+sysfs Interfaces
+================
+
+``/sys/kernel/kho/incoming/state``
+    Status of the incoming KHO handover.
+
+See Documentation/ABI/testing/sysfs-kernel-kho for the sysfs ABI.
+
 debugfs Interfaces
 ==================
 
diff --git a/MAINTAINERS b/MAINTAINERS
index 875e1f32d5e7..7219e457b330 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14800,6 +14800,7 @@ L:	linux-mm@kvack.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
+F:	Documentation/ABI/testing/sysfs-kernel-kho
 F:	Documentation/admin-guide/mm/kho.rst
 F:	Documentation/core-api/kho/*
 F:	drivers/of/kexec.c
diff --git a/kernel/liveupdate/Makefile b/kernel/liveupdate/Makefile
index 1db58ff72bfb..39e51344a373 100644
--- a/kernel/liveupdate/Makefile
+++ b/kernel/liveupdate/Makefile
@@ -2,7 +2,8 @@
 
 kho-y :=								\
 		kho_core.o					\
-		kho_block.o
+		kho_block.o					\
+		kho_sysfs.o
 
 kho-$(CONFIG_KEXEC_HANDOVER_DEBUGFS) += kho_debugfs.o
 
diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 22e4d11052cc..064ad54c8e91 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -102,11 +102,13 @@ struct kho_in {
 	phys_addr_t bootmem_phys;
 	char previous_release[__NEW_UTS_LEN + 1];
 	u32 kexec_count;
+	enum kho_incoming_state state;
 	struct kho_debugfs dbg;
 	struct kho_radix_tree radix_tree;
 };
 
 static struct kho_in kho_in = {
+	.state = KHO_INCOMING_NONE,
 };
 
 static const void *kho_get_fdt(void)
@@ -1782,6 +1784,11 @@ static __init int kho_out_fdt_setup(void)
 	return err;
 }
 
+enum kho_incoming_state kho_in_state(void)
+{
+	return kho_in.state;
+}
+
 static void __init kho_in_kexec_metadata(void)
 {
 	struct kho_kexec_metadata *metadata;
@@ -2037,6 +2044,9 @@ void __init kho_memory_init(void)
 
 	if (is_kho_boot()) {
 		kho_mem_retrieve();
+		/* kho_mem_retrieve() drops the handover if it fails */
+		if (is_kho_boot())
+			kho_in.state = KHO_INCOMING_REVIVED;
 		return;
 	}
 
@@ -2058,6 +2068,12 @@ void __init kho_populate(phys_addr_t fdt_phys, u64 fdt_len,
 	bool populated = false;
 	int err;
 
+	/*
+	 * A handover was passed, so report it as failed until
+	 * kho_memory_init() has reserved the preserved memory.
+	 */
+	kho_in.state = KHO_INCOMING_FAILED;
+
 	/* Validate the input FDT */
 	fdt = early_memremap(fdt_phys, fdt_len);
 	if (!fdt) {
diff --git a/kernel/liveupdate/kho_internal.h b/kernel/liveupdate/kho_internal.h
index 5c3cc7ad784b..e0eec4260d4d 100644
--- a/kernel/liveupdate/kho_internal.h
+++ b/kernel/liveupdate/kho_internal.h
@@ -22,6 +22,14 @@ struct kho_debugfs {};
 extern struct kho_bootmem *kho_bootmem;
 extern unsigned int kho_bootmem_cnt;
 
+enum kho_incoming_state {
+	KHO_INCOMING_NONE,
+	KHO_INCOMING_REVIVED,
+	KHO_INCOMING_FAILED,
+};
+
+enum kho_incoming_state kho_in_state(void);
+
 #ifdef CONFIG_KEXEC_HANDOVER_DEBUGFS
 void kho_debugfs_init(void);
 void kho_in_debugfs_init(struct kho_debugfs *dbg, const void *fdt);
diff --git a/kernel/liveupdate/kho_sysfs.c b/kernel/liveupdate/kho_sysfs.c
new file mode 100644
index 000000000000..8b9a70f171af
--- /dev/null
+++ b/kernel/liveupdate/kho_sysfs.c
@@ -0,0 +1,54 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * kho_sysfs.c - kexec handover sysfs interfaces
+ */
+
+#include <linux/init.h>
+#include <linux/kobject.h>
+#include <linux/sysfs.h>
+#include "kho_internal.h"
+
+static const char * const kho_incoming_state_names[] = {
+	[KHO_INCOMING_NONE]	= "none",
+	[KHO_INCOMING_REVIVED]	= "revived",
+	[KHO_INCOMING_FAILED]	= "failed",
+};
+
+static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
+			  char *buf)
+{
+	return sysfs_emit(buf, "%s\n", kho_incoming_state_names[kho_in_state()]);
+}
+static struct kobj_attribute state_attr = __ATTR_RO(state);
+
+static struct attribute *incoming_attrs[] = {
+	&state_attr.attr,
+	NULL
+};
+
+static const struct attribute_group incoming_group = {
+	.name	= "incoming",
+	.attrs	= incoming_attrs,
+};
+
+/*
+ * Set up separately from kho_init(), because kho_init() returns early
+ * when KHO is disabled, and a rejected handover still needs to be
+ * reported then.
+ */
+static int __init kho_sysfs_init(void)
+{
+	struct kobject *kho_kobj;
+	int err;
+
+	kho_kobj = kobject_create_and_add("kho", kernel_kobj);
+	if (!kho_kobj)
+		return -ENOMEM;
+
+	err = sysfs_create_group(kho_kobj, &incoming_group);
+	if (err)
+		kobject_put(kho_kobj);
+
+	return err;
+}
+late_initcall(kho_sysfs_init);
-- 
2.56.1

