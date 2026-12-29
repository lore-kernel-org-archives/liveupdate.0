Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561264;
	b=45taiGa/QE68sj2Xi3PtyZjn6chRQGRhYtzU7nGwvRLYahVAh9AblwzEeb+uMl+9yk0D
	 W75AJt+bXCXXKfmoExaROLvJ2IZ7dJLwGBwrQX2VLSEQzEyCicgSsGiO/37FXFWVvW0Sp
	 PZpcf3M8yC7GBrJRoq+PTZxA9ni1SiCvUJdbab/Y5TY50GohRPs/6sSSS41kpvWMQlPpk
	 lgna6USNsBdQKYgZDjyrbgrxC36ihfwNvsMUvfSFpDtV+v9794deBp9HjEqIlMYucGjYr
	 ux2oW2uFehRz5YyeNZ78O1oppIgAni9kOK8xQU20TIAYzt+edgipRZD3Jo/I6y6bOAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=3jpiZApLuZDJu0jvjwo3cRFGxQEEjS8NKxfN1jRMDO8=;
	b=kHgPcCeA4dTybIkaFb7tLPrLLdG1aTfptkD3RCDQPswAYMz489nEG0oy9EicszJOmDY+
	 V/UWa1SznmtfzkJaPAsWGmdx6TH4WWRCDVCLqUxhMyWnNSUMTcIDGfbcCOsyA/GsoO19U
	 hXF/mSHbPUr8rY9boeltLV8IzDJOA0GIDShktlEkRovuQVcpIzXL4qMbk1P+vxKcTnyQP
	 iIrZRiYkmKkNp4glHLmXnwnUlA3ckx9qYvs4Zz/CGU2qr0WnxOqopC0mDUzLyV12bx95m
	 ddRICfV5fDFmGAlUkfdbdgvVT8A3CDI0Dt6NLRrdT7PYSbGh+bNh9hHHjGfqAXNEz/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qLr0pLfD;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A83B606C958
	for <liveupdate@lists.linux.dev>; Tue, 29 Dec 2026 16:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A83B606C958
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qLr0pLfD
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso59824295e9.0
        for <liveupdate@lists.linux.dev>; Tue, 29 Dec 2026 08:21:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561262; x=1799166062; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3jpiZApLuZDJu0jvjwo3cRFGxQEEjS8NKxfN1jRMDO8=;
        b=qLr0pLfDEh450/lzzIEUB9yRyEj4zkND6bqEkCoOHdCMe/G+XZ5MZbg5YZlClIYoj0
         vt1t7oYNUBzK542VCQun8yHHqwKCfjiaV819rGJdU9jnPAu6WQYHop30zPrDh/u1LrPl
         64TFKwZ3P/HtBpPNSZJ0wA68Fy6NCy3x0QlAE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561262; x=1799166062;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3jpiZApLuZDJu0jvjwo3cRFGxQEEjS8NKxfN1jRMDO8=;
        b=yh67BwxRw6NUSIINvNwVFTc65ix/azy4uJgmtTnUd7N/WRs7rO5P6Llfo2Q/jq3aVH
         fshM95WN+AburnRxAMeW8oo+oeIz0JiGLWO64Zn1W1pn+nYhW6cZTolXB9lcl8o9ujgK
         HWJiNSnCfeIFuB4zbUhS1IOM0fquC0NOBFezS4iPc9/WxzCKk79N5BIddyzd9gDC9Ej1
         shw3Q1EM4Efafyb94DW9IOd2oqUCmVKoflLCzrjA78diE+be3unffSA/w6AfhC2Bht0W
         ew0wgBSSR8EogyP/yJiXrAZ4Lbd9Tkmr2p31Xs0hQO3DjL9sEcXG87tZ6cRJWCIFD6hP
         NyJw==
X-Forwarded-Encrypted: i=1; AL+hErFqgKBB4IkiF90W74442JdWF2VVdgCSkgqht+JrENa5ZxrIQPUMPBOYyFzFSoaHvRfEH3eSnU1njrFJ@lists.linux.dev
X-Gm-Message-State: AB4q+uGBGRjHaBNgLGmIBSu6yOT8TIjD8GDsFgRHABN4xVgPfWH3CHAv
	crkaP+TkS9ZO8NuPpvc5Nipy+GQOKvvtcOgRs/NoLiw525hFI8xo4BXx3y7OMFXXEV0=
X-Gm-Gg: AZFdTZcxZgpaJgRZII7qBsMTaQrGmnhLwxahYJjzWNwJtu9YWM6sSxbYf26oiMoYAZb
	GOdmXnveUJk6QbbtV0XYB+O7cFYZ8EcuQwylPJZbPd7Bm67eHbn3tTnGO/a8b4k5h9Y9clr2vxc
	LsSR+7Lz9SfCZxWnCERJwI2bqNXPPGFWc8bEaA63RBHVCR8Llo4RJa5EbOUZEsHVuDNv+RbiyII
	5AJvNLnDvpcRUBSC40VudHmix7NzOvV3J7Kqj1MDN9PPsOqtsFaEB1E5Sie414XOKqP+b/qh0v/
	o+gNmsqyfh3b8sDEpBX6e8F4rHDYAHdHOBgDnIha2zqNy5eOixRvvXW9sp4Gsb+3Ff9TdgYqplY
	f1xl031s9LiUSwoBOkEMrLHw1aSRNdHweV6nkaOFqCVQmA+2w0ZDkaFkImCvz0yzoAkPvQaBKjz
	STpAZh3zvI82pbl4gryNM1YgXo/5Pw5zopgZkZYyhBetT99afrhTjfz4VzmPJVfAABg+moUpgK6
	kHv+KSVjstuHZyLQGjvI2KF8altx0uUcCtmgOF4cPAimmWg6P2wrsCqwdam4r2DPAVqIR7oAIbP
	04pq2XTM+cuIRfPVnhaQqk0tE+jM+SOM0gw+tHhaDHUpdGwP3aDRxkWVZJ6V4VXaGFzVSj7J67t
	Gb4OuM1InHRFFbwaKmRWaJm9TnYH8CC/eQ5yU1YnLKdcU7rn9TJg48fWk8ZfVzVhCKU2nttMjGh
	TgU2sIKl1P2iFQR+wkoru5MOzq4KklgFPfy3S/bI4uPvYHtAuU2btuTGc8jqrg9EjO6KkH2Tnd4
	vw6zB4/R5um
X-Received: by 2002:a05:600c:470a:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bdcf8ce2f8mr373949515e9.19.1798561262598;
        Tue, 29 Dec 2026 08:21:02 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm541907015e9.3.2026.12.29.08.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:21:02 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:53 +0000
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
Subject: [PATCH v4 7/8] liveupdate: expose the sequence number for
 consecutive live updates
Message-ID: <2682c6cf962dd8423b5d49d63a38130cebc72f73.1798561164.git.chris@chrisdown.name>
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

Export LUO's live update sequence number, so that fleet monitoring can
compare hosts on their first live update with hosts that have been
through several.

We want this because some bugs, like memory corruption, may only show up
after several live updates in a row.

LUO already logs the number when it boots after a live update, but our
collector can't rely on kernel logs from every host. Add it as
incoming/liveupdate_num, next to the incoming state.

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-kernel-liveupdate | 9 +++++++++
 Documentation/userspace-api/liveupdate.rst        | 2 ++
 kernel/liveupdate/luo_core.c                      | 5 +++++
 kernel/liveupdate/luo_internal.h                  | 2 ++
 kernel/liveupdate/luo_sysfs.c                     | 8 ++++++++
 5 files changed, 26 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 26f27c94990b..3d222c49d1f7 100644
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
index 27289ad969d2..1f526b445453 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -212,6 +212,11 @@ static int __init luo_late_startup(void)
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
index d25ea4be76b9..24e488d0614e 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -118,6 +118,8 @@ struct luo_incoming {
 
 extern struct luo_incoming luo_incoming;
 
+u64 luo_liveupdate_num(void);
+
 static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
 {
 	struct luo_session *session;
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
index ab3f0f84b49a..a3adb3a7aa5a 100644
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
2.98.0

