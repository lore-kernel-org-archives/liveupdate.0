Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561233;
	b=lUuA8YZxwKtn/Zzqodfoy92HVU1+tkSBvHZ96Vsi61AujLbsMm6Ws0WZODiqbnik/+1q
	 GiRqTgUP652nND5LljRFNvatOkrsbsLXqk5JHi/zUqgumXbNv3HpiLVk7MA9uIGIQu1QG
	 sdA1UQG0B5Oc90XvTTKgc+6sH3dvadA22+7TkbOHP5yLvrGJ9Ca7hnkfHqkrVMX/PDHgg
	 KshuW3gv986on8N5hx6uBaY8LeSOsiGZH0n2pVKcQ4v/DvOPRDJOFnqA3GT9KkUnwu9n/
	 79NJYd9i1viFLbffOF2OIfKdH5EuMtQOWLkMqHnOlC/lYrWKCqW6wreN2/aeVUFZoCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=8QK/FRdYkmfm1afLuwP1S3/tNZFn95j+4NNGcHybhl4=;
	b=pvm0cJ2zBSI8qh6ZfpA08RFI+BdMD4o0akWBlKoZUz127QVJI0SKJLk+EIPLZvh0ez/Q
	 4tMJ+0HKP14/VpC3crwcLMR88Q1OtT8n8EjIM9RYE0uFU6W1QqhVBRtgZw0Zx5ahClP8E
	 Xf1gscspay4qXJttOWkRVP14CyCDmo5rjf532v1e8xB/lx1rvhg3OzdYKPfkLJ042tGk4
	 WeF8EAYEuJbIljMzikrfRlE5CrlcL6c/SQ9LfgdOHP5cXBIJtSM8bIP9DmkjWtfa1ekVM
	 HQv4NJY6xqjGQ2OB/38MTA3sl6Lr0MpQzxJgQhdHxnserYgmnAN9d/R9YmZ6//Yvgkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=xbcp8J9c;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51CE606AEA4
	for <liveupdate@lists.linux.dev>; Tue, 29 Dec 2026 16:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C51CE606AEA4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=xbcp8J9c
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so4423373f8f.2
        for <liveupdate@lists.linux.dev>; Tue, 29 Dec 2026 08:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561231; x=1799166031; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8QK/FRdYkmfm1afLuwP1S3/tNZFn95j+4NNGcHybhl4=;
        b=xbcp8J9c1yQdCz2MK+JD8C8ScY1tYeYm+2XZpZ+pTr0RSm2UcF3PZij3Aae5umvy2I
         wzcS5iHR8S33jE9pByoSeUCjCpfNmjJedPXw6ezQfuSnBKc9s1b9jS8zUUKH5e9BohXi
         KiyjbHIOi+aJrrtupXX7AAbOBTS9pytd6d2oM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561231; x=1799166031;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8QK/FRdYkmfm1afLuwP1S3/tNZFn95j+4NNGcHybhl4=;
        b=GtmV6YZBN/tmKEH54nWvNfCNN92kDW1U1gV+rktx8DHnZrMbyTjXZO8IKUrHGfrJOJ
         pCDNrTGnrJig9zVF93nLp4qhk7yDUGfWT6n+XSdXWBQ5yB0+0NZhX9Fa9t+WuSVacDlS
         rogLNKR7DIE+gG0HsPPiUuvBey0INuVNz39XGzaAf7fKrk6lG8Tp3B9E8qI6XLEIn/ls
         UKrvLai16PDU1PVql7IsGX6MbTnkVUaWJ1WKZLzTZNOst749Cuqx4FIJVl7zZ14Ojo4S
         cXPPfck53ijooMMI421qMzYsoYA9elv7BarB3IQ7SG8CBaCDYfqnZaBhp/+RGMbFiP28
         sRmA==
X-Forwarded-Encrypted: i=1; AL+hErHYwggng5+y9+J7x8Pz2viCOo2hgFRKflRHKVqdz2N4Qzxm4CjSr+d4YPPmSwhF7whMsmdaKfEquD9L@lists.linux.dev
X-Gm-Message-State: AB4q+uEkCTXLK/SQk7eGy/sVRvVCI54TnQ15EEK+JlnipDsM7FKFctGx
	o59ZkmOMGBcyfwkNqn2VOhOVFfiYPZYE2c9/kh1/DZUXgK6E274i/TN0Wn8Xolq8apA=
X-Gm-Gg: AZFdTZeE2kuquMI/Uh86y20jdWOwpabp6lEzKdVRnLgxriS0OF2ovb4YLdtPSj1P2Rx
	VYj5fv7WEx+RX/IKGqej/RDrm9dM4ZUhuSNa3dUGrNo6Rr1D2MNTDllyrJZn2Lsv/jbZXxovb+M
	J9uiG6Axmq+Wmohl7wvWUBDEhOBNtNsIykXyafZEKpnTW/yW5JQ8OIPUIT9juGpIu/ocEGh8/cN
	ufIotKGoqoBLvBJ21xlK0InF/cC4jEQjCQJyzZmImxp2hYqKbwYLrp/qi4tPAEVMZhuMp8tb+pn
	l3toCCfJGbKWJvHxPSQu/I5FvuIH8Ykwey0mffNETzyjONftQu5rlHa54iRTIu8Wdc7DjGTOhmx
	3ZOuVLdL2lQAgWnJzcXIxaLyGU5dYnDa/Zw7695ZdrZVHXAbv+2yOBRlaiR6mszTYN6f4nAGw7K
	uTOq/EWgjjVuf95VVNZ0JPWOGJNT5GLAgrKfLGtpeAYiyLFBO/Y/Cn3IKWLYIXaWh9+AwDva0EV
	MfA09nDHinnFjp8TKOKyw84JWy8rA0BCAEV8fNBJYn2VtPRJpfXowOeLCtYl/b7cJB1OCtxA3MT
	oqzQ2wQPwxMijRHHmDbUO4FkBzPZiN8H4PoVPA17GzeVw9vRp7wOxws0ux28h0K3wb4gDL3a+aR
	bNOdCVxn6MeaipL8/WtqwleahKM4WqncWerOb4qEw1vcng7YMQ3iF0XO8Gj8CQN5PAtJYInu3P4
	QtHkPhhROiFWtRfImjZGWmI3wgueefba7LN/vgzXEpDShBs53/lsYkxK4/5Uszh7ylKxuy58yvu
	jTA3zXoUODBkg==
X-Received: by 2002:a05:6000:29d6:b0:4f1:5e7e:a9f1 with SMTP id ffacd0b85a97d-4f15e7eb417mr13100678f8f.21.1798561231054;
        Tue, 29 Dec 2026 08:20:31 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm49680910f8f.48.2026.12.29.08.20.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:30 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:20 +0000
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
Subject: [PATCH v4 1/8] kho: reclaim the metadata page left reserved after
 kexec
Message-ID: <39349d86eec8884abdb57b536e71d4156ec73f30.1798561164.git.chris@chrisdown.name>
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

After a KHO kexec, the new kernel keeps the page holding the previous
kernel's kexec metadata reserved for as long as it runs. It only needs
the page once, since kho_in_kexec_metadata() copies the previous release
and the kexec count out of it at boot, and nothing reads it again.

Free it with kho_restore_free() once copying is complete.

Tested-by: Breno Leitao <leitao@debian.org>
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
Reviewed-by: Pratyush Yadav (Google) <pratyush@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 055e0fa3e604..22e4d11052cc 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1826,6 +1826,8 @@ static void __init kho_in_kexec_metadata(void)
 
 	pr_info("exec from: %s (count %u)\n",
 		kho_in.previous_release, kho_in.kexec_count);
+
+	kho_restore_free(metadata);
 }
 
 /*
-- 
2.98.0

