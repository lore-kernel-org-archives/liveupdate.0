Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802900;
	b=jeMMDjd++APVvP3dVpDcbb65tu5mhb/fUHZieZX2v08kQxWfC5exSTkk5Rmww93oTFQA
	 vAi5V4p1+S2sP4Z57N2CogBiJKl4n7V40dhZ84Fg34Eld5/E4ZM0UdltrkvjTcQ0OXHr7
	 WISdJEK0syYVt46/3WslIfYH5F4+ukLFnsrrhIeLLHML9gFUGOorxNWTdZ+4lowM+jmH1
	 UB5K5p2uKf4oybR+xuSVptciRU0CX8wllj85MxLy9YC0oMg9bO+WBp+NjCC+yClh5xt6M
	 Dc7t4H50WAxgL+jr9PLjPD2q/2oMIrVYMMdTPNtGFVMu4C2KUMOFUK/5VopcCuCxjmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=ElKdVI3E9KnGSKYGB9ue/xL2jZOExXWSVJ0s72IIgyQ=;
	b=v8j+0/4Qfb6xMnpwndwWZbFiyEbeSUzw9+cScq36pXiAY2qwjFVc4XJJGGpIKj+ZmqFy
	 vnTJmHvZew5SRhBHdUjwq3M/M9KRVDwI7+N9m90wY69W2kkeiMJjcoGFtYFITP0g7k40L
	 f8mFRxyNiCAWMBhL41rUM5wAElIvo+AMGEwMfRIjzJQQeaVnpSB3MHRCR6ALq/kumpOZP
	 fqjNZ6AyNP2WjXW0c2HO4E2MEb4ML8VgpXlD73mJS0MzOdUfLxVPnNtT5fhad76RQgAjz
	 q4Kuj3iWSs4ldJVcFC0OjEOMNDW3iBlLHkUMNCXU0fa4fhWbsFIWyiAgRupqDrQKxoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=PSKnTgzG;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89575606A68D
	for <liveupdate@lists.linux.dev>; Sun, 20 Dec 2026 21:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89575606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=PSKnTgzG
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so35773545e9.1
        for <liveupdate@lists.linux.dev>; Sun, 20 Dec 2026 13:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802899; x=1798407699; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ElKdVI3E9KnGSKYGB9ue/xL2jZOExXWSVJ0s72IIgyQ=;
        b=PSKnTgzG6gTnIpDP2izkJX3rzSaEWRYXCObQhapu4MfyGz5C+07XPY+ngaWoui/UBM
         5xn3eroV8aKKLWG5273uOkN/6jFN13U6Dd3MEmJDoFS2x/rvHDxpIoYNtdIEIO9vyef8
         DFu2h7d+wgwfX5HlLN00s9jz8pMoubMt5HUls=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802899; x=1798407699;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ElKdVI3E9KnGSKYGB9ue/xL2jZOExXWSVJ0s72IIgyQ=;
        b=IM0IxG5loG1Z/bfVHwGJIUBPpoLjRTDej2V2EfHowhAnJ9q+rtky+tZYaSfaG6nVT5
         24eCTMKZR1GM1xfH7ekE42nyMUwqZE1GA2dloeSnCONCIJ32WFi6BFXys6avGM6ElfCD
         BL/lRjAKz9SFl1u8oKxwF0PavSXPX/JyIxPiT+1Y7t30zU80tuR8LLAQfXooHCkuDVM3
         Gtl7pCo5nHBX2gAk1N21VX46lEykER2B4e9UNAiIcG4wOqx9HqERlvgL7f4qJeWjDGEb
         AaQzI5Vz4hiYhiEN39gtOwafodSlPHBWYvZZPMTcOfIIt5Id0PmSzU2gILTQrs9JoFdW
         +TSA==
X-Forwarded-Encrypted: i=1; AL+hErH/1tnSCELWNJgIPr6NJaFdXqPZVBomaVtcBdpjP1+dIL9SDEde/OID6zKzn+cUB2B2r8TZqtrMEmlm@lists.linux.dev
X-Gm-Message-State: AB4q+uH4DpTfxmi+W5bEI4jMvU+w4nbVkxja7glt6/NxTpC/30pctE9h
	hdPkKtX7Z8V8r5OMrSNdobEns7CoJtQcVAh696bBy6sgjzYmZSg69aFV3nSfLqxuOoo=
X-Gm-Gg: AZFdTZfnXPIiAt/21z5dEmQilHudiZRLDX2ag/Q3xNaNUXwjUeAT+XRhi0pkgWYeA4/
	AekgnKXjHggj/GnmZ68kzfvwNjt3PJKEqDGPNE0cH7JS4LkjoisbswuV26FEcAMeuVkdyssEa7z
	O8zRBVSUHKFkPgE7hL9cXlsceLZHuwfYE/1wEBYnq7gA79C2uVOiNJ90NhFHQxZCbFOjsKN7xPt
	WeOm5B9oZ6cvgM9Arfnpz397DmESSaibJpLOGbA8yKFD9Lb6c9OTxWuNuyTiFXUPswn2aAszDnh
	0xZhPIxAZvUnazCZylkZYreZ1q83Zw7L90ozx8FewcrHbMu/vDHPNdxfhqtpDAGBJD/He6hTzW9
	nvxDtXtPkG9wpWARcb+0zXyiNsVN7Br5vQCdwrfO6mG5IkNWRQkTrJ1p76SDaqAfNuNhhxDFAzc
	Sw5FrYRwlpTTfR47YoF0aGMOJxN0qsSEMsX7y8JVIqyo8gFUtZJj6Ks0evqt4h8pR5Zg1hesbPK
	AAbKd/WAeM0l8YiMYpZx7QjYnheFFY2mQXnP0CrkL/lnnBF7gB+lNOMlcfnYpj+Op+QJv1pq6m9
	2e6Itm634qtl92lRk+WwbPT8LLHX1hy8TVsSfh0j0859ulzVfvFXfmlmmJBY7cnNA91Z60IoumB
	utvjlqSbW9Zb930dey+wsWPzBL+yGY+jv8LcsU1kfjhxE8Ax8L4OvnJVI6v1Hm4x2l8b4tLPDeJ
	2TC+JOKT3kVDQ0zX9j6fbKTpCMK+D0jRnaYSvBVqkgsTQ+qka6nKNUg4fvs0RnWm9UmedNaNL+A
	Q/W9rpyFsRpRUNMQfC+MGgmRJ3c2k/dsDfh3HqX4i+O8wshAYkD0QphIkh0kb1E
X-Received: by 2002:a05:600c:6612:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bdb28ca2fcmr82319675e9.22.1797802899040;
        Sun, 20 Dec 2026 13:41:39 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm6428608f8f.12.2026.12.20.13.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:37 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:35 -0800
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
Subject: [PATCH v3 7/8] liveupdate: expose the sequence number for
 consecutive live updates
Message-ID: <123b51b4c40cba184ce3a33c5ed30d090bb7df09.1797802756.git.chris@chrisdown.name>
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

Export LUO's live update sequence number, so that fleet monitoring can
compare hosts on their first live update with hosts that have been
through several.

We want this because some bugs, like memory corruption, may only show up
after several live updates in a row.

LUO already logs the number when it boots after a live update, but our
collector can't rely on kernel logs from every host. Add it as
incoming/liveupdate_num, next to the incoming state.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-kernel-liveupdate | 9 +++++++++
 Documentation/userspace-api/liveupdate.rst        | 2 ++
 kernel/liveupdate/luo_core.c                      | 5 +++++
 kernel/liveupdate/luo_internal.h                  | 2 ++
 kernel/liveupdate/luo_sysfs.c                     | 8 ++++++++
 5 files changed, 26 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 886e8a8e155c..938a90e634f9 100644
--- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
+++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
@@ -24,6 +24,15 @@ Description:	read only
 		the underlying KHO handover.
 Users:		system monitoring
 
+What:		/sys/kernel/liveupdate/incoming/liveupdate_num
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		LUO sequence number passed by the previous kernel. Reads 0
+		if no LUO state was handed over, 1 after the first live
+		update in a sequence, and increments with each update.
+Users:		system monitoring
+
 What:		/sys/kernel/liveupdate/incoming/sessions/count
 What:		/sys/kernel/liveupdate/incoming/files/count
 Date:		Dec 2026
diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
index d9d7b5f9a39b..1093406743d5 100644
--- a/Documentation/userspace-api/liveupdate.rst
+++ b/Documentation/userspace-api/liveupdate.rst
@@ -50,6 +50,8 @@ Monitoring
 
 ``/sys/kernel/liveupdate/incoming`` allows monitoring of incoming session
 and file retrievals without opening ``/dev/liveupdate``.
+``incoming/liveupdate_num`` gives the LUO sequence number for the current
+boot.
 See Documentation/ABI/testing/sysfs-kernel-liveupdate for the sysfs ABI.
 
 See Also
diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index 3519ee3fa201..bd1a7793e86c 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -207,6 +207,11 @@ static int __init luo_late_startup(void)
 }
 late_initcall(luo_late_startup);
 
+u64 luo_liveupdate_num(void)
+{
+	return luo_global.liveupdate_num;
+}
+
 /* Public Functions */
 
 /**
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 41bc1a312d8e..53a65adca8eb 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -117,6 +117,8 @@ struct luo_incoming_stats {
 
 extern struct luo_incoming_stats luo_incoming_stats;
 
+u64 luo_liveupdate_num(void);
+
 static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
 {
 	struct luo_session *session;
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
index e64c9993d8cc..427899dfeb70 100644
--- a/kernel/liveupdate/luo_sysfs.c
+++ b/kernel/liveupdate/luo_sysfs.c
@@ -23,8 +23,16 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 }
 static struct kobj_attribute state_attr = __ATTR_RO(state);
 
+static ssize_t liveupdate_num_show(struct kobject *kobj,
+				   struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", luo_liveupdate_num());
+}
+static struct kobj_attribute liveupdate_num_attr = __ATTR_RO(liveupdate_num);
+
 static struct attribute *incoming_attrs[] = {
 	&state_attr.attr,
+	&liveupdate_num_attr.attr,
 	NULL
 };
 
-- 
2.56.1

