Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802898;
	b=jWrTY4PMtQBTDBy4aXDCdqP2AStVfOcD4faqas0ex9IVzhCdv46lFG5ILwOpe6xp/lOt
	 NK6mZzcXMxbBy3yHRa08LwapiBbNn7iCWmAhKKO+6Mp+Nqp3x8nrGkOHf96DDvigIZ7Ag
	 FYwsmmRBdyi2W3G+xaW2HnfrleT9VTqqik8U/53a6WA0KqoFYu0AZeQIZUW/B+GhyRWLh
	 q1DjIQPKw4VfsyCipqiw6+Gw49VN2a5pXJfKeeVtx7vammSKuoCJtvWonxnXtUtJayQBo
	 IVJhgY5QxN69yeHUTdDnAo1PFbuPB/DUGtEr9/lGSrE4bvaBrDaE9DeWfgtHEf/puWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=pvbOfzYxFxWTAHSAzylkPJimzdke4lUTigL0dQ5Auy4=;
	b=3Rz7E0MO6xz5IoS0l048DHdRkkDrpDx/U++i9NWrQbzTbLaNYizBTJP0DZHQ4NUoeMyT
	 C/zP+fqE65/p+2GkGuXnA99ZeYWjUP7aZRivWoXtNZU+rIMo1QdRR0axnmoqV9BtiGf3n
	 m14Bh+G81RZ+2j719pZ6fO4Hk9yPn/sqc5ELaLtqni8gTV73345VNXT1HyS3fT9YWc4VV
	 TFSum8ZGXY8fLcMoOSqSXxzERK7KdeES6SDg6Zs/Yv7cBeM+vbBHx6C+Dln7/F77QtKrn
	 aV5y+Jq5efA08BXGuqj9xx+Rp15RREUuOBuKDR9xrAcekSkI+Ge5uk+ECrzMhhM0Dng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XgFWK3vb;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13593606A68E
	for <liveupdate@lists.linux.dev>; Sun, 20 Dec 2026 21:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13593606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XgFWK3vb
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efce28383aso278683f8f.1
        for <liveupdate@lists.linux.dev>; Sun, 20 Dec 2026 13:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802896; x=1798407696; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pvbOfzYxFxWTAHSAzylkPJimzdke4lUTigL0dQ5Auy4=;
        b=XgFWK3vb4or1iun/2gGkjAHjyJVUp7m+jY7M5eKsCzbjNzRhD3LJ93yoihDVt19Q+H
         KPHsW1Fb8L8ezBT+hABGnBVGZicBC1Utzbtg5bnTc3xEqtf9BquzfYj9P/NstpEV7YP9
         s7FyBR+N3jVn4nKZapysuBbvFCHEEIRhic4Ao=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802896; x=1798407696;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pvbOfzYxFxWTAHSAzylkPJimzdke4lUTigL0dQ5Auy4=;
        b=YF735TMw5wbkB9RxNt3QUYJCmqp0SThh99qmc5feXckeonFHF6PfbAWnemlO63I+qx
         gmUD5NbYrLgOqeGzwGxWgQrgCOApE+GtOVIT072WeNMBFDB7JmjndTER99YiX+joSToO
         lmKkWyVSC3F0zgunDI6CjvFaTa6HbDrZJuBM/kCJCKXYDgqcik+DW44IDoIWR1yncLRn
         TcxjW1rA8oJYQ6IhK8euhvnoK7u2bL35uzS4YiORxYGvJURiQR+MIysKcZnirv9AO1/G
         H/0coseapeDqZ05Ww/1zLBhq6bHVpzO21Ozfk5nFGoPlcgjxC4pg61XysS++j7O/ZJyg
         0qCw==
X-Forwarded-Encrypted: i=1; AL+hErFsaivpmM/W0yMuKLhLlhX7LFpRl2JTpNdFHmFkvd8cBu7+cFrvt8GJyp1RrgLkwiCXaAJWMysdUhOu@lists.linux.dev
X-Gm-Message-State: AB4q+uEY+TzDGBDwzcp25wPDAa1D/uGozJr/tRyF8QsexjcyzagoNaGC
	0ut83b/JQuDsbRvevJIYPEuTsc7olPXvmTc1X4t1fKGSFcTY/Dn02sIMTTWs2fIsmoNXvfxgK8R
	bC32qPYB1hnQ+7F8=
X-Gm-Gg: AZFdTZc3ccH/qT0lSj4Aw3/JHCIeJ+BYtHKJOyLvOqTDMOQ0lM26yI/2Fe3MvtGBYgp
	ln3771vv9F//YPt/fcqNmpc9ClFuTEJjY35iH+EicrZ+90L2o0mpwFdylfDkDr4F3Pya/BpiDPb
	Ka4O+hAaHqESKsfGfpeDXQwxFsTDT/TGAX8ldVa2VcVqf+eRVCVhowKFskNyC7kuV8qHAIBdA68
	FaMix6wJJZKPAvBLhwX3iyHgRIJRtb3mIqa5EF+24SuMNRbgGxv5RUIXj0vfAJkh8BJwqjpTzMq
	cvZoCW7jC1K29BVOY9PVIu1kB1nrZHGX8ObuGiVYFox6/1Ct9eXdQAK586Ta4oaLmo2OLPUKtq6
	QZ3OiU18qny6k5+3p0HdOel2w6+hOWsLaPFMXzVKXmw+OquLRvO618ew+0AR0suL0zcqhQqD1pQ
	TWRgt84nSdjc8XJcMwTz3uy9RyLtkoGDnQv25KbEWlj8mhNw5G9eu/Ha6wqKRwhGUZmbdsMoUKG
	oZx7bNgH5Zb9XKYgqEpk+DWepCrObtz3StHA1GL4f5Z+N3DZI2JRiXNIG4Y97OkiNmN5hmjkQOO
	iy1lv3rXVG0bFxzPh6w0Iax1fZVxb+0P5C2WQ0/yJPbqx6r4HkkHyYmId4CCfSTro1+dZnBTyrd
	/DJj5SVRW6wDHiVYv/m9C0g+XPv8eN1Uk+X/CTiWsmhI+zgjEIE8tPt04+xaAoUh2Id1znWEGTD
	zEmicabWWze3Ofu9mv9ZFyAVINAzx58Q1jbF7/nXG4BBy7ng5C0/q6wDTdR+kmWvIpM7oLddLty
	kK6ARFi4dla3qA9M75azKSvS19ZvCNk3umIQsvG8QY=
X-Received: by 2002:a05:6000:3103:b0:4ef:920d:4d5b with SMTP id ffacd0b85a97d-4ef920d4e71mr5150774f8f.32.1797802896392;
        Sun, 20 Dec 2026 13:41:36 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm12679302f8f.29.2026.12.20.13.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:34 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:33 -0800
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
Subject: [PATCH v3 6/8] kho: report how much handover memory is preserved and
 restored
Message-ID: <5503b3e719928702d49b24044d19b899fecd7666.1797802756.git.chris@chrisdown.name>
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

Most memory the previous kernel preserved stays reserved until its user
restores it through KHO, either to use it again or to free it. If
nothing does, it stays reserved for as long as the kernel runs. On a
hypervisor host that can be gigabytes, but amusingly nothing really
shows it reliably. The host simply has less memory than it should, which
is not exactly obvious.

All preserved memory is reserved in kho_preserved_memory_reserve(), and
everything restored through KHO goes through kho_restore_page(), so KHO
can count both easily. Add preserved_size and restored_size, in bytes,
to /sys/kernel/kho/incoming/.

For example, after a live update preserving a 64 MiB memfd:

                     preserved_size  restored_size
    before retrieval       67403776           8192
    after finish           67403776       67395584

The 8 KiB left are the incoming KHO FDT and LUO's FLB header.
reserve_mem regions are also used in place, so only count them in
preserved_size.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-kernel-kho | 16 ++++++++++++++++
 Documentation/admin-guide/mm/kho.rst       |  3 +++
 kernel/liveupdate/kho_core.c               | 16 ++++++++++++++++
 kernel/liveupdate/kho_internal.h           |  2 ++
 kernel/liveupdate/kho_sysfs.c              | 16 ++++++++++++++++
 5 files changed, 53 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
index f485c8fd994a..d78f25907efa 100644
--- a/Documentation/ABI/testing/sysfs-kernel-kho
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -9,3 +9,19 @@ Description:	read only
 		           the walk of its preserved memory map.
 		"failed"   The kernel rejected the handover.
 Users:		system monitoring
+
+What:		/sys/kernel/kho/incoming/preserved_size
+What:		/sys/kernel/kho/incoming/restored_size
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Bytes preserved by the previous kernel and bytes restored
+		through KHO, respectively. Both are 0 if no handover was
+		passed. If the handover failed while the preserved memory
+		map was being walked, preserved_size counts the memory
+		reserved before the failure, which stays reserved.
+
+		Memory that is used in place rather than restored, such
+		as a reserve_mem region, is counted in preserved_size but
+		never in restored_size.
+Users:		system monitoring
diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
index 51ecf29599b8..d278d1372ed4 100644
--- a/Documentation/admin-guide/mm/kho.rst
+++ b/Documentation/admin-guide/mm/kho.rst
@@ -100,6 +100,9 @@ sysfs Interfaces
 ``/sys/kernel/kho/incoming/state``
     Status of the incoming KHO handover.
 
+``/sys/kernel/kho/incoming/preserved_size`` and ``restored_size``
+    Bytes preserved by the previous kernel and bytes restored through KHO.
+
 See Documentation/ABI/testing/sysfs-kernel-kho for the sysfs ABI.
 
 debugfs Interfaces
diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 064ad54c8e91..edcaa108e7d3 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -103,6 +103,8 @@ struct kho_in {
 	char previous_release[__NEW_UTS_LEN + 1];
 	u32 kexec_count;
 	enum kho_incoming_state state;
+	unsigned long preserved_pages;
+	atomic_long_t restored_pages;
 	struct kho_debugfs dbg;
 	struct kho_radix_tree radix_tree;
 };
@@ -546,6 +548,7 @@ static struct page *kho_restore_page(phys_addr_t phys, bool is_folio,
 		kho_init_pages(page, nr_pages);
 
 	adjust_managed_page_count(page, nr_pages);
+	atomic_long_add(nr_pages, &kho_in.restored_pages);
 	return page;
 }
 
@@ -644,6 +647,7 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
 	info.magic = KHO_PAGE_MAGIC;
 	info.order = order;
 	page->private = info.page_private;
+	kho_in.preserved_pages += 1UL << order;
 
 	return 0;
 }
@@ -1789,6 +1793,18 @@ enum kho_incoming_state kho_in_state(void)
 	return kho_in.state;
 }
 
+unsigned long kho_in_preserved_size(void)
+{
+	return kho_in.preserved_pages << PAGE_SHIFT;
+}
+
+unsigned long kho_in_restored_size(void)
+{
+	unsigned long pages = atomic_long_read(&kho_in.restored_pages);
+
+	return pages << PAGE_SHIFT;
+}
+
 static void __init kho_in_kexec_metadata(void)
 {
 	struct kho_kexec_metadata *metadata;
diff --git a/kernel/liveupdate/kho_internal.h b/kernel/liveupdate/kho_internal.h
index e0eec4260d4d..d3688819e204 100644
--- a/kernel/liveupdate/kho_internal.h
+++ b/kernel/liveupdate/kho_internal.h
@@ -29,6 +29,8 @@ enum kho_incoming_state {
 };
 
 enum kho_incoming_state kho_in_state(void);
+unsigned long kho_in_preserved_size(void);
+unsigned long kho_in_restored_size(void);
 
 #ifdef CONFIG_KEXEC_HANDOVER_DEBUGFS
 void kho_debugfs_init(void);
diff --git a/kernel/liveupdate/kho_sysfs.c b/kernel/liveupdate/kho_sysfs.c
index 8b9a70f171af..a252b4866c97 100644
--- a/kernel/liveupdate/kho_sysfs.c
+++ b/kernel/liveupdate/kho_sysfs.c
@@ -21,8 +21,24 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 }
 static struct kobj_attribute state_attr = __ATTR_RO(state);
 
+static ssize_t preserved_size_show(struct kobject *kobj,
+				   struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%lu\n", kho_in_preserved_size());
+}
+static struct kobj_attribute preserved_size_attr = __ATTR_RO(preserved_size);
+
+static ssize_t restored_size_show(struct kobject *kobj,
+				  struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%lu\n", kho_in_restored_size());
+}
+static struct kobj_attribute restored_size_attr = __ATTR_RO(restored_size);
+
 static struct attribute *incoming_attrs[] = {
 	&state_attr.attr,
+	&preserved_size_attr.attr,
+	&restored_size_attr.attr,
 	NULL
 };
 
-- 
2.56.1

