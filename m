Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561244;
	b=c/J1uYw7WbERfhOczU1RfgZk0PR76RSPV3BV8urXMCEXgwd5uMTvHFz66o14TzEBfvtR
	 hey4WMgnxzT81Jo/G7HxPL0SVfB+K4gzGlYRAShNU/W7+txgcrX6VOQfVx1CPe1czoVJo
	 0jNNe5ubWbCpbNSMinq41QytJNeApCnv1Cx8BTKWq4pmj3TObuS/JjnbWM28m7ShUVU3C
	 dL8rd6Vg+G6sJcYfn5tCKNs8Q3aF86ky3bmyhj9AyAcynX4Vz5sHleHmNh1/VfXnKIMrY
	 d0wQItOIQC7hgFyrTvPq/jn1jBLwWMCH09RX8HL+0IK6aCcjf3GaEvHqdq1yQll1Dsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=4iuGaXj0FiTQ4meTxZVowSUYAiVFNaPcD+mPvG3wnEE=;
	b=bywb9G4ZmtRR0IUWOah0w73rP0lrOmMJDfu/1BtjfKgYpHAx0BKgBSQhSsEVknmO69g3
	 DPlSVzTz9NlD9eZBU/i7ax+1/S3Z338Lw32oVroyXVmMJuNioEIfi1ZXROjckqc4rqapl
	 glW3iT8VXvHiUYi1ua4M7YqtyDcjA8VFQqH7J/VSVttI3k1dp4B3IBP3PWSMcYPLWU9Kb
	 8pyWZBFdZ5BVdfZuZIBxeJnr6QFS/EnpUOXDv1zuqpW10g3Up2VsqortT6Hm+t8j24jSd
	 oYeDY/Hdxth84ljzTuMDxT2tO7mY+LTcHlPdn+3B3akWQIclyOJEaAgJB+dB4F13WDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="lwkQN1/y";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F926606B026
	for <liveupdate@lists.linux.dev>; Tue, 29 Dec 2026 16:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F926606B026
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lwkQN1/y
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so14281115e9.1
        for <liveupdate@lists.linux.dev>; Tue, 29 Dec 2026 08:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561243; x=1799166043; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4iuGaXj0FiTQ4meTxZVowSUYAiVFNaPcD+mPvG3wnEE=;
        b=lwkQN1/ywXl0+UmFEtnaNrRl5f6ZwIDwmBQZ4Yc0zwFS0Iv/jazASxg1BTudYx1EpR
         /9aw20voEgIMFMYJ7dNdcehw36cQzaWP7tCE4cQxNH1W/QwCYdKodvxFXJX6Q40ogg+1
         qaGTGVoJchLzeuQIjJ2x5g2kesi+mAV8njApA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561243; x=1799166043;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4iuGaXj0FiTQ4meTxZVowSUYAiVFNaPcD+mPvG3wnEE=;
        b=O1GVbqpwX5mTJy+dyclPxVSn7mAKqJk9Op7ZGRLlOFjWyPyCQdD2bYK/SJXpmaO2Wd
         +ffOjhlrEFimbi7307k+chHMtH5aLSWUYiDpckdyNnUiI83Ra/DcA5yNAWsgChPpl2wZ
         /qqUouhWC+41FKZubEDbYsn6x7XtkjyPYMKBFBEYGgfDw7Uuf+mE4nT0xPEDhXaoU6h2
         BcxB9a+yfOgnzGpToMkIfINjmpgwFoHozIpleEqJIk9hri11js315+gaQ77+cezFyhOw
         FmeULzETpP+Yo8GXzSKe/8W0f0xX292SDlofBZ8W4q6IFDtjS1ZROxxw9CeX82OBGQN+
         Vszg==
X-Forwarded-Encrypted: i=1; AL+hErHJ6uf7cKm27r89SvrzsQvDgcApiLFz6JQpfArQp1VJOf8ohkGMlGKS40YdkTISH6Fwa1bWiHdFl2ks@lists.linux.dev
X-Gm-Message-State: AB4q+uFDHtob4iRuv1gGNykYFedfZsIqF11XxZnexw1+Ra7Iz8e4E8OA
	TM7buY6GRMB9h/wXzZB80EzbAfrsdCDlUxzgUBuzejSEXCkl1UYX4l23HfFt1P9Yx8M=
X-Gm-Gg: AZFdTZfujTVzo5p0Edefvvrr6UggJ4/zkke5HUIozVrmA2DSFxSUdilzFnk6LY2N8np
	vtKQ3fCVBaYywbjYArylHSts25r8wMj8ZU0UQcF77SfJkPSS2WQfutYp91I2Y2TewRwlUSgom51
	BHMzjm+Jlyoe/q/3Fa7aDIcPmhjcH/Z429qdMhL8b2EeAWgCNZ6fwPLxs5YMeIMpwG7tIA270d3
	s1H/zbQhiAr8/kKKrNyELGmOeSBoC+CPxI4HgU9ylf7jfAb/+QQNIsE5ND1eL658jX+/w6z3O31
	p+UAY1rqm1aiQxpB8Y5NxvRpzU1Rfm0+r0aIvDdV8QaOWjgbQghrOGoZC+VKFGGaHOCUj0dPxuA
	Hssjd2fh5wQSoY5ZVazxoH2tuIRKCHYIC028oezofxur4uvKfv+Q1DZwQKiUrVTR5Zd2hgo0SnI
	nZPqt0UVa4kOXEWUSXxut9nFYPHsampeSfdtdyvagXwzqQzgaXVfyTEZAo+/Hogkfe5uRMOU88V
	ZBTIZhnu9yyDZPiTfhUKuLSvFe6FIEhbB9BScNirbMt32WbPVDGdJcwaepgFLVyVVyivpXEDiz8
	Kbm6JHtFTFOV0S7GB1lRGL5f05edOpK7MeA4oVaGl6JN8vm0FVrH0VxV4hp9a/a9gRkQ7KqEdAI
	IA0duCcOoC0iD68PozCj9cgBd/3xI0k3+bM+afjDBscx++KwiKsgMwa7KsdlkSQD7degCb7zttt
	TpuOhmz+WRcXRB0sufRVW2QdYjUcgaHHpxDGARbl1kQJQlUTbG9xiGkMSbgmLRwyhnowwWNM/D6
	6uX3OA7El5C
X-Received: by 2002:a05:600c:1987:b0:4bd:ccad:aecb with SMTP id 5b1f17b1804b1-4bdcf8c7071mr398632295e9.12.1798561242584;
        Tue, 29 Dec 2026 08:20:42 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc96c7b69sm257035445e9.3.2026.12.29.08.20.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:42 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:32 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v4 3/8] liveupdate: add sysfs counters for incoming sessions
 and files
Message-ID: <e6eb27a522ac3f88be1fb7818be7051acd961cb8.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Our rollout also needs to stop if a file can't be retrieved, and we want
to track files that userspace never asks for.

Today the process that tries a retrieve sees its error, but a fleet
collector can't see that error or tell whether a session went
unclaimed.

Add counters for the incoming sessions and files to
/sys/kernel/liveupdate/incoming/, with a directory each for sessions and
files, so either can grow more attributes later:

    sessions/count
    files/count
    files/retrieved
    files/failed
    files/dropped

A collector can stop the rollout on files/failed > 0, and track files
that were dropped or are still held. The session owner already knows
which VM or service it belongs to, so there is no need to expose session
names.

sessions/count and files/count come from the metadata the previous
kernel handed over. They are counted once at boot, so a collector can
see what was handed over even if nothing ever opens /dev/liveupdate.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../ABI/testing/sysfs-kernel-liveupdate       | 25 +++++++-
 Documentation/userspace-api/liveupdate.rst    |  7 +++
 kernel/liveupdate/luo_file.c                  | 17 +++++-
 kernel/liveupdate/luo_internal.h              | 19 +++++-
 kernel/liveupdate/luo_session.c               |  8 +++
 kernel/liveupdate/luo_sysfs.c                 | 58 +++++++++++++++++++
 6 files changed, 130 insertions(+), 4 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 1e01b9daebb0..63ad884ab34f 100644
--- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
+++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
@@ -2,7 +2,7 @@ What:		/sys/kernel/liveupdate/incoming/
 Date:		Dec 2026
 Contact:	liveupdate@lists.linux.dev
 Description:
-		Incoming Live Update Orchestrator (LUO) state.
+		Incoming Live Update Orchestrator (LUO) state and counters.
 		Present when live update is enabled. Each attribute is read
 		independently.
 Users:		system monitoring
@@ -20,3 +20,26 @@ Description:	read only
 		- "failed": Deserialization failed. Opening /dev/liveupdate
 		  returns -EIO.
 Users:		system monitoring
+
+What:		/sys/kernel/liveupdate/incoming/sessions/count
+What:		/sys/kernel/liveupdate/incoming/files/count
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Number of sessions and number of files handed over by the
+		previous kernel, respectively, as recorded in the incoming
+		session metadata.
+Users:		system monitoring
+
+What:		/sys/kernel/liveupdate/incoming/files/retrieved
+What:		/sys/kernel/liveupdate/incoming/files/failed
+What:		/sys/kernel/liveupdate/incoming/files/dropped
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Number of successful retrieves, permanent retrieve failures,
+		and files discarded at session finish without a recorded
+		retrieve outcome, respectively. Each file is counted at most
+		once, when its retrieve outcome is recorded or at session
+		finish. Lookups of unknown tokens are not counted.
+Users:		system monitoring
diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
index cdd74627ab75..d9d7b5f9a39b 100644
--- a/Documentation/userspace-api/liveupdate.rst
+++ b/Documentation/userspace-api/liveupdate.rst
@@ -45,6 +45,13 @@ For details, see:
 - `sd_pid_notify_with_fds(3)
   <https://www.freedesktop.org/software/systemd/man/latest/sd_pid_notify_with_fds.html>`_
 
+Monitoring
+==========
+
+``/sys/kernel/liveupdate/incoming`` allows monitoring of incoming session
+and file retrievals without opening ``/dev/liveupdate``.
+See Documentation/ABI/testing/sysfs-kernel-liveupdate for the sysfs ABI.
+
 See Also
 ========
 
diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
index 9bda37b0dc4f..5580b9295f88 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -110,6 +110,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/atomic.h>
 #include <linux/cleanup.h>
 #include <linux/compiler.h>
 #include <linux/err.h>
@@ -545,6 +546,16 @@ void luo_file_unfreeze(struct luo_file_set *file_set,
 	memset(file_set_ser, 0, sizeof(*file_set_ser));
 }
 
+/* Record the first retrieve result. A negative status is permanent. */
+static void luo_file_set_retrieve_status(struct luo_file *luo_file, int status)
+{
+	luo_file->retrieve_status = status;
+	if (status > 0)
+		atomic_long_inc(&luo_incoming.files.retrieved);
+	else
+		atomic_long_inc(&luo_incoming.files.failed);
+}
+
 /**
  * luo_retrieve_file - Restores a preserved file from a file_set by its token.
  * @file_set: The file_set from which to retrieve the file.
@@ -613,7 +624,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
 	err = luo_file->fh->ops->retrieve(&args);
 	if (err) {
 		/* Keep the error code for later use. */
-		luo_file->retrieve_status = err;
+		luo_file_set_retrieve_status(luo_file, err);
 		return err;
 	}
 
@@ -627,7 +638,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
 			  luo_file->file, GFP_KERNEL));
 
 	*filep = luo_file->file;
-	luo_file->retrieve_status = 1;
+	luo_file_set_retrieve_status(luo_file, 1);
 
 	return 0;
 }
@@ -724,6 +735,8 @@ int luo_file_finish(struct luo_file_set *file_set)
 					   struct luo_file, list);
 
 		luo_file_finish_one(file_set, luo_file);
+		if (!luo_file->retrieve_status)
+			atomic_long_inc(&luo_incoming.files.dropped);
 
 		if (luo_file->file) {
 			xa_erase(&luo_preserved_files,
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 7022854febda..d25ea4be76b9 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -8,6 +8,7 @@
 #ifndef _LINUX_LUO_INTERNAL_H
 #define _LINUX_LUO_INTERNAL_H
 
+#include <linux/atomic.h>
 #include <linux/liveupdate.h>
 #include <linux/uaccess.h>
 #include <linux/kho/block.h>
@@ -92,11 +93,27 @@ enum luo_incoming_state {
 };
 
 /**
- * struct luo_incoming - Incoming session state
+ * struct luo_incoming - Incoming session state and counters
  * @state: Deserialization state.
+ * @sessions: Session counters.
+ * @sessions.count: Sessions handed over by the previous kernel.
+ * @files: File counters.
+ * @files.count: Files in those sessions.
+ * @files.retrieved: Files retrieved.
+ * @files.failed: Permanent retrieve failures.
+ * @files.dropped: Files discarded without a retrieve outcome.
  */
 struct luo_incoming {
 	enum luo_incoming_state state;
+	struct {
+		u64 count;
+	} sessions;
+	struct {
+		u64 count;
+		atomic_long_t retrieved;
+		atomic_long_t failed;
+		atomic_long_t dropped;
+	} files;
 };
 
 extern struct luo_incoming luo_incoming;
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index d4e895cdbae9..fb4fcde1d951 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -537,6 +537,8 @@ void __init luo_session_setup_outgoing(u64 *sessions_pa)
 int __init luo_session_setup_incoming(u64 sessions_pa)
 {
 	struct luo_session_header *sh = &luo_session_global.incoming;
+	struct luo_session_ser *ser;
+	struct kho_block_set_it it;
 	int err;
 
 	if (!sessions_pa)
@@ -546,6 +548,12 @@ int __init luo_session_setup_incoming(u64 sessions_pa)
 	if (err)
 		return err;
 
+	kho_block_set_it_init(&it, &sh->block_set);
+	while ((ser = kho_block_set_it_read_entry(&it))) {
+		luo_incoming.sessions.count++;
+		luo_incoming.files.count += ser->file_set_ser.count;
+	}
+
 	sh->active = true;
 	luo_incoming.state = LUO_INCOMING_PENDING;
 	return 0;
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
index 87b423ac8c2b..ab3f0f84b49a 100644
--- a/kernel/liveupdate/luo_sysfs.c
+++ b/kernel/liveupdate/luo_sysfs.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 
+#include <linux/atomic.h>
 #include <linux/errno.h>
 #include <linux/init.h>
 #include <linux/kobject.h>
@@ -31,8 +32,65 @@ static const struct attribute_group incoming_group = {
 	.attrs	= incoming_attrs,
 };
 
+static ssize_t sessions_count_show(struct kobject *kobj,
+				   struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", luo_incoming.sessions.count);
+}
+static struct kobj_attribute sessions_count_attr =
+	__ATTR(count, 0444, sessions_count_show, NULL);
+
+static struct attribute *incoming_sessions_attrs[] = {
+	&sessions_count_attr.attr,
+	NULL
+};
+
+static const struct attribute_group incoming_sessions_group = {
+	.name	= "sessions",
+	.attrs	= incoming_sessions_attrs,
+};
+
+static ssize_t files_count_show(struct kobject *kobj,
+				struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", luo_incoming.files.count);
+}
+static struct kobj_attribute files_count_attr =
+	__ATTR(count, 0444, files_count_show, NULL);
+
+#define LUO_INCOMING_FILES_COUNTER(_name)				\
+static ssize_t files_##_name##_show(struct kobject *kobj,		\
+				    struct kobj_attribute *attr,	\
+				    char *buf)				\
+{									\
+	long val = atomic_long_read(&luo_incoming.files._name);		\
+									\
+	return sysfs_emit(buf, "%ld\n", val);				\
+}									\
+static struct kobj_attribute files_##_name##_attr =			\
+	__ATTR(_name, 0444, files_##_name##_show, NULL)
+
+LUO_INCOMING_FILES_COUNTER(retrieved);
+LUO_INCOMING_FILES_COUNTER(failed);
+LUO_INCOMING_FILES_COUNTER(dropped);
+
+static struct attribute *incoming_files_attrs[] = {
+	&files_count_attr.attr,
+	&files_retrieved_attr.attr,
+	&files_failed_attr.attr,
+	&files_dropped_attr.attr,
+	NULL
+};
+
+static const struct attribute_group incoming_files_group = {
+	.name	= "files",
+	.attrs	= incoming_files_attrs,
+};
+
 static const struct attribute_group *incoming_groups[] = {
 	&incoming_group,
+	&incoming_sessions_group,
+	&incoming_files_group,
 	NULL
 };
 
-- 
2.98.0

