Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802887;
	b=x3m+V/FPv8uwDsGIpxcEyzrWdLEIrWknEy4cIBkUft9mdI40DbWJGxur1xHrCT5+FBcp
	 nLl2ixA6T8K5yjKk77YyxMUtGK0RrtKFY6ehgL8Ec3KpSwdiHfoe0Ve6MO2gHIlmu3+CN
	 oAHgX6Cs7B+1mengK5JFgaMrOmH7pM9otDsGDLQIWkclnkXAxKdz1LHSejrI5twKBpn+Y
	 UX1zMrVAKEynaAx2kJWaSSimNa6v6BGP8+F052+hPSLRj+XQ0qQecP6g2Ww1q8tAIYqRo
	 szNEJMRTgZ5gbO7BcAQl/aw18Xk1s1jdm4WCRT1vU0Ap3skgeguaD/DsPARL9iiFelQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=WtqbDvMYA1g3T9sohihAvd6KGvHJEfTreRYCVWHJqvs=;
	b=0yO1w92dztCZ0fUaoc9jl+oJrghOerimoRsruuLPc74Ij/kebiJsbW+TuSZMLILHO0PW
	 ZuGTZXyAXUg06e0frTKmOI+ndAiyJTXG5xQHgF96xicebn4t+7B9pZHQxCacL/R9IbTPH
	 5nfG18jlzm2yhm5nkrlP3pCehehDOPOXSGxTG/vSfgw6WVJQjyjnZ+ZsvW0UER1mvi2CG
	 6upTjLCp+W8MGDHsI2HBWoyv9DaOiWuME2sJKpBW6yjCi41yBD3GxH4TR67d4E1B6MrpA
	 iMAEXClCa26jaKK24EGlKXZPz539WqDwrKAIR4mYaXlCYofYqJHSiHu1Lu/zixo31BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UOS7hi61;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C2C6606A33F
	for <liveupdate@lists.linux.dev>; Sun, 20 Dec 2026 21:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C2C6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UOS7hi61
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so22262375e9.1
        for <liveupdate@lists.linux.dev>; Sun, 20 Dec 2026 13:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802886; x=1798407686; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WtqbDvMYA1g3T9sohihAvd6KGvHJEfTreRYCVWHJqvs=;
        b=UOS7hi61AuzFu9U+CkXL2uLsjU+vYC/Ak9Wh34HmeptcksLenggN1DWc1QWJhAAFYC
         KxfXD3SIPrehz5C/XuiGUgG+lyjLzqlPso3jcltmzUjPUwN5WlMF5+RbTAR48NqoVj+D
         EX0YRoR+ghHIElFfBmICE7fTzP8vLfJ3HmVqE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802886; x=1798407686;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WtqbDvMYA1g3T9sohihAvd6KGvHJEfTreRYCVWHJqvs=;
        b=iUL+7Fvkuv15JB15qRNtb7BoBcpYGOASdTA3KS7jlChAe6pmV42CfHapwXnIMVf8IV
         XdZp7Y0OdXVq17f5yFk2J3Bzcy4v896hhk7zLm5EATNDPKHaWxwpG1F3QbhSd0pgV+Yz
         wNF2ElSnAKVU6Hp5PaC5k2h9FydZx7NDMUA4bWsAB0aeWopjkCyY2SI7UxFb611pwVFS
         aZDjrpoA3ABiMyd2S9bgreBfrJN79tjHmB3zoP8kHizwwTC3IGoi5CMFPdaKQ6K/5QJ3
         T1e1C/KeFjw8g4QEtaKcwLcVTbgo/YnyJeBHXi0ZmsdjcQOWbsbdH7M1lqjTxn7X9nu6
         Ftrg==
X-Forwarded-Encrypted: i=1; AL+hErE11lhTBaUeCrEuoiCHWu8cZKTHvS/PVZjA4rTS0TWAt2mlRP8Ut2gWmYwbzgW1GTzWnR6SOpx2tfs9@lists.linux.dev
X-Gm-Message-State: AB4q+uHFU92CLSbfVaWKlBZOxhUK4r+AZ4hr4YLymFG8PfYWyg9oVyeL
	jb1cCzAjYJoiQvyOBqXKEBqzhc60f0mK6HfeQdyGS8+Hcae/a24U76TRznU33gzt2C0=
X-Gm-Gg: AZFdTZe1v1dKUXeB0O643rN2KEYa2CwwXGcLvWL9qfyfclkTMfyTyB3w0BZfFe40KtR
	/VSjFglMXMtRG/2RJkvCz+3WCYCSfjdJ0CVPNp9BIhnvfne/o5moFHeOCQqhShocbdRj94kD3E9
	VUbfNvrdcWZT6gNk0Fh3USTFGRPvH/wIyAEZRqeLqMFWE94BC2xbcMFdcxsYiH3IkZ8dPTlOEqT
	nibk4nSc4upMSEmjSR9NECzwgV/3t2YynIbQzU7bZcDAdauleoOUUb1j4zWyVXS2FDoJpz+woJo
	8+Wpp6W0GT6xqRkiGhXT9jB/5nVAVxD0xQSzPQcDigYsvjEZisRnD1bm9oORhXIwt+EjZ8eezyW
	KIzPFSF+AjvqKSGJMlPKmCgnZWcQT/rmQE8Ntty3Blry//QXd+ZNRwYRuuNrouqXmqjntwrSESw
	OoL3l8fPoY0GVdELkOQjAYMxIau5OpDAyd14i8u7iebFzUPRWv8UC050GmFlxDxEi2RhV57qU8A
	vRfAY9onwAEH8i072++dOFDz5q7aoqRVyOOfT5TBoLjYmzvCmHmvJQ3kNimP4YAsryeaKhnlYHQ
	pxYpxJZVjlJtaiN1ItM2Ih/eTQXpHrzq/VA6zjuX4k9xIDq6AuDAPbylVnQCuxychDK07ZxbJ3u
	vKueY3uuXghAbv9dbevoxtBRpLkbN4XQfyldfIHX2RWJqh6rs61nGbK51htrNAIQZZqBVzaIYMQ
	MjpenDhZmlJ3lD/apZf8SDUUP2Nb2ezqDR8wMRJrSNTe0nXpTXkJmBNjfolyer059HTooSoEaNj
	Km1M+vbxNDusujqzbsOb/Es0aF6KZA3ab4OVN3LtyjaMUXUvq6rEEWmR+b9ae6U
X-Received: by 2002:a05:600c:a00e:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdb2482340mr89889715e9.0.1797802885666;
        Sun, 20 Dec 2026 13:41:25 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0d5ec9fsm145499935e9.0.2026.12.20.13.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:24 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:22 -0800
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
Subject: [PATCH v3 3/8] liveupdate: add sysfs counters for incoming sessions
 and files
Message-ID: <cb8c6c559f619b4d30f9588a0a2e09a4738dc7dc.1797802756.git.chris@chrisdown.name>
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

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../ABI/testing/sysfs-kernel-liveupdate       | 24 +++++++++-
 Documentation/userspace-api/liveupdate.rst    |  7 +++
 kernel/liveupdate/luo_file.c                  | 16 ++++++-
 kernel/liveupdate/luo_internal.h              | 18 +++++++-
 kernel/liveupdate/luo_session.c               |  4 ++
 kernel/liveupdate/luo_sysfs.c                 | 45 +++++++++++++++++++
 6 files changed, 110 insertions(+), 4 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 928459c95d81..1f9facc38bd8 100644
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
@@ -20,3 +20,25 @@ Description:	read only
 		"failed"        Deserialization failed. Opening
 		                /dev/liveupdate returns -EIO.
 Users:		system monitoring
+
+What:		/sys/kernel/liveupdate/incoming/sessions/count
+What:		/sys/kernel/liveupdate/incoming/files/count
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Number of sessions deserialized and number of files in
+		those sessions, respectively. Counts can be partial while
+		incoming/state is "pending" or after it changes to "failed".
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
+		retrieve outcome, respectively. Retrieves and failures are
+		counted when they occur.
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
index 9bda37b0dc4f..441b1494777a 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -545,6 +545,16 @@ void luo_file_unfreeze(struct luo_file_set *file_set,
 	memset(file_set_ser, 0, sizeof(*file_set_ser));
 }
 
+/* Record the first retrieve result. A negative status is permanent. */
+static void luo_file_set_retrieve_status(struct luo_file *luo_file, int status)
+{
+	luo_file->retrieve_status = status;
+	if (status > 0)
+		atomic_long_inc(&luo_incoming_stats.files.retrieved);
+	else
+		atomic_long_inc(&luo_incoming_stats.files.failed);
+}
+
 /**
  * luo_retrieve_file - Restores a preserved file from a file_set by its token.
  * @file_set: The file_set from which to retrieve the file.
@@ -613,7 +623,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
 	err = luo_file->fh->ops->retrieve(&args);
 	if (err) {
 		/* Keep the error code for later use. */
-		luo_file->retrieve_status = err;
+		luo_file_set_retrieve_status(luo_file, err);
 		return err;
 	}
 
@@ -627,7 +637,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
 			  luo_file->file, GFP_KERNEL));
 
 	*filep = luo_file->file;
-	luo_file->retrieve_status = 1;
+	luo_file_set_retrieve_status(luo_file, 1);
 
 	return 0;
 }
@@ -724,6 +734,8 @@ int luo_file_finish(struct luo_file_set *file_set)
 					   struct luo_file, list);
 
 		luo_file_finish_one(file_set, luo_file);
+		if (!luo_file->retrieve_status)
+			atomic_long_inc(&luo_incoming_stats.files.dropped);
 
 		if (luo_file->file) {
 			xa_erase(&luo_preserved_files,
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 964261c55975..41bc1a312d8e 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -92,11 +92,27 @@ enum luo_incoming_state {
 };
 
 /**
- * struct luo_incoming_stats - Incoming session state
+ * struct luo_incoming_stats - Incoming session state and counters
  * @state: Deserialization state.
+ * @sessions: Session counters.
+ * @sessions.count: Sessions deserialized.
+ * @files: File counters.
+ * @files.count: Files in deserialized sessions.
+ * @files.retrieved: Files retrieved.
+ * @files.failed: Permanent retrieve failures.
+ * @files.dropped: Files discarded without a retrieve outcome.
  */
 struct luo_incoming_stats {
 	enum luo_incoming_state state;
+	struct {
+		atomic_long_t count;
+	} sessions;
+	struct {
+		atomic_long_t count;
+		atomic_long_t retrieved;
+		atomic_long_t failed;
+		atomic_long_t dropped;
+	} files;
 };
 
 extern struct luo_incoming_stats luo_incoming_stats;
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 382177c1bc04..fd9cd81f4255 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -582,6 +582,10 @@ static int luo_session_deserialize_one(struct luo_session_header *sh,
 		return err;
 	}
 
+	atomic_long_inc(&luo_incoming_stats.sessions.count);
+	atomic_long_add(session->file_set.count,
+			&luo_incoming_stats.files.count);
+
 	return 0;
 }
 
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
index 7774e46de79d..e64c9993d8cc 100644
--- a/kernel/liveupdate/luo_sysfs.c
+++ b/kernel/liveupdate/luo_sysfs.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 
+#include <linux/atomic.h>
 #include <linux/init.h>
 #include <linux/kobject.h>
 #include <linux/liveupdate.h>
@@ -31,8 +32,52 @@ static const struct attribute_group incoming_group = {
 	.attrs	= incoming_attrs,
 };
 
+#define LUO_INCOMING_COUNTER(_dir, _name)				\
+static ssize_t _dir##_##_name##_show(struct kobject *kobj,		\
+				     struct kobj_attribute *attr,	\
+				     char *buf)				\
+{									\
+	long val = atomic_long_read(&luo_incoming_stats._dir._name);	\
+									\
+	return sysfs_emit(buf, "%ld\n", val);				\
+}									\
+static struct kobj_attribute _dir##_##_name##_attr =			\
+	__ATTR(_name, 0444, _dir##_##_name##_show, NULL)
+
+LUO_INCOMING_COUNTER(sessions, count);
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
+LUO_INCOMING_COUNTER(files, count);
+LUO_INCOMING_COUNTER(files, retrieved);
+LUO_INCOMING_COUNTER(files, failed);
+LUO_INCOMING_COUNTER(files, dropped);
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
2.56.1

