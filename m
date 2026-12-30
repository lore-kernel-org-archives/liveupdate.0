Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622726;
	b=Bk1rgO29ldoz5Y0sgZjlGccqI8WvdORNZj8cylerxuvZl7VDc0Ibz1yy4xf9u0Wp+AeD
	 +OjSlwAvQJDLNIvrUb7GKMAqgaCS3nPKDVbWD9TcHK1qSKDs1CsxLjrcqDIqe8a6htSFO
	 +lEviotlQLwjLTZjifo173kZlBXbfQBQ2XYZxXi45fH6o1AbyxhfM13m8iFnPUh1dlERq
	 DHJS8nO2mF/B0VRweGFVuMOHB2BCuykjgflGr03WWRSDwsi9nffltE/jSai1a+zon9uDE
	 HDlJuACjkyjrvl+oAAxUoHtXNrIgfMterB6ZFX0Vy5rNSoC73OXdZe9V+zkDaLDrfcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622726;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=UTaBt9FccPouBLnjqqjnpjXbNcK7cEBSGqYGcrqIDbY=;
	b=qZPzEE3HYMeNwAZ4WlBobRBurFSjjxZbfhLhCmEeHUsDiyUf4QAZD9GytYF8DcbbMUVk
	 ++xcCyTUTkySGzhoHu8zyy1HKvkrjkuY+V3bo4LBKkCSlV2fqQ9SpxbDlorOlazBsjzTW
	 CXrzNNDJk+FFUe3r0U158OYm402n01vTf1bFKS0CHnvoB9stRWS4zfwopgq6FlXEEjWV6
	 Bfn/LrODgEALnea7RK7iQOw771eDh8Oj/MXzgzg0mC6D9GfRMlpAOvv2IivWSfafMGiz4
	 /ukXkzlXdlRxvt/4Bk/qp+7Lv7EorxYCi53QQn/Iv57RsE96WH2g+kberpup5mgfixA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DtqMn5Hj;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC360606A683
	for <liveupdate@lists.linux.dev>; Wed, 30 Dec 2026 09:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC360606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DtqMn5Hj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622724;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UTaBt9FccPouBLnjqqjnpjXbNcK7cEBSGqYGcrqIDbY=;
	b=DtqMn5HjUmc4VG3cHeKqVs5CYOwzMFQsz5jEnDBhTASOF+cEveTu/GSFhckFrkd3oTcN82
	aZxLQEX5pW6L9UKuup7LgHzfopXhZWxuGBfJk2Hpy9h+A83/zpm/bDtQ2QUqNMtYGnAME/
	3Y6AjAGEWjYVkuW/idIDSNMraKLY5Vg=
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-83-zWyhmLRgNkqbUBSGHTnnvw-1; Wed, 30 Dec 2026 09:25:23 +0000
X-MC-Unique: zWyhmLRgNkqbUBSGHTnnvw-1
X-Mimecast-MFC-AGG-ID: zWyhmLRgNkqbUBSGHTnnvw_1798622722
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f747a69ac6so53718425ad.0
        for <liveupdate@lists.linux.dev>; Wed, 30 Dec 2026 01:25:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622722; x=1799227522;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UTaBt9FccPouBLnjqqjnpjXbNcK7cEBSGqYGcrqIDbY=;
        b=qtdAZ1JTz3LpSOw+zXz2q3/AepL0xQUQJnYcMRiU5RPD2p12KWAQmKDUeJdIUxtv8E
         P0PW+811Zmmxin/L2yMHskIlO8INbDtjyx1MA4lBeSsKH/kJuP1hGNa84qIiZ9trjnbf
         SjncLOsoHOxOu6Vh2QZXt42UK9Wlqc8d7BtABD66pJLv10SRr+qviI2zeNBB9iLy5wZz
         0iwPwY7O+9mtDwXJ3JIzVI6jxO3VWWPHGslW9oHQPSynY2FF5ezTkCdiY/Uf2G66HXGi
         HYYFYkXhJRTD3Peh7I35pz6Do9S+B0ZLmc0EaDPvaIuzzBbRS7fsplxkqGZvTQ2UoRPJ
         hJnQ==
X-Forwarded-Encrypted: i=1; AL+hErEx0tF3Z6IP5knc8G7ZpsghTl4CWshU9B/g3S0Ko8H9lURyllh0kD25UEMopvcFuJjYtoYP0qwwyqeQ@lists.linux.dev
X-Gm-Message-State: AB4q+uEbmAGEI2xQGvle9wPii4FNhHiljWP9C4i4wyp0MQ4/mjfH3II/
	D5VXRDu9Ncofko0AWcdu+ee6LE9aAIAocvfNh6cfAcDwfAGvlxK9hBq2Lk/HyymmiWXyWaNs0tn
	mKNqDXnnclQwcagbp3ckQGJVR0+w05uXX9NmspvDmCry7aot/O3mtGTXOVOjC6MA=
X-Gm-Gg: AZFdTZcmCgBx9/1BRbEwhhqk9j/ckcsDqtoFxlRkhY79oEE/ar/CNpEHNT6cbmUMFZ1
	347gzRvi3PXeS5x47PrX1oS64vI0t0k5lPOoB2lrGbUUtTQdCO5OLabXi6H8Gqy5ylskByZ1G/c
	xzJxeQMsBGHnnoR6YFgtqHMMyKWoV0PrjgER6HIrXUWvQxfUinDbjCF6bl0k8ic0VetPiFcNYmz
	hW6SOOYbd5ft2ukPqH1zClaeA8ufqz7smWj9Z7Dht0UFUmrnr+4h20seLO7gxdiIInhjnOBX0b4
	qgovsgNcdtjztqO+yy9zQ3TXYQ7Te5F9RVZ7stPe/4TB1eqAERk0/NL155ehIcu9vjQg/0kD2l1
	YMfqFygWCrw8XQqlaQHYa9lXpDyfnHmtw6wYfcHHZnmAv+aOSrcmC3Ar6eZiQZ0+1Wv5ifSWmtQ
	LMF0DnR5EMA9Q4x79k77cFrFYPB2dUK5SR3Agsx0FZpARAhCBiAp8qWj0=
X-Received: by 2002:a17:903:1905:b0:2f7:e9b2:5b4d with SMTP id d9443c01a7336-2f7e9b262a2mr119212135ad.10.1798622721923;
        Wed, 30 Dec 2026 01:25:21 -0800 (PST)
X-Received: by 2002:a17:903:1905:b0:2f7:e9b2:5b4d with SMTP id d9443c01a7336-2f7e9b262a2mr119211685ad.10.1798622721383;
        Wed, 30 Dec 2026 01:25:21 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm151489215ad.5.2026.12.30.01.25.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:25:20 -0800 (PST)
Message-ID: <12d2b189-5b10-4b5d-9c01-acbbab9f5afb@redhat.com>
Date: Wed, 30 Dec 2026 14:55:10 +0530
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 7/8] liveupdate: expose the sequence number for
 consecutive live updates
To: Chris Down <chris@chrisdown.name>, Pasha Tatashin <tatashin@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
 liveupdate@lists.linux.dev, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
 sashiko-bot@kernel.org
References: <cover.1798561164.git.chris@chrisdown.name>
 <2682c6cf962dd8423b5d49d63a38130cebc72f73.1798561164.git.chris@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <2682c6cf962dd8423b5d49d63a38130cebc72f73.1798561164.git.chris@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: RTN6U9s_cQviKogToZj7E6128AROMochwb_wZ_eb258_1798622722
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 29/12/26 9:50 pm, Chris Down wrote:
> Export LUO's live update sequence number, so that fleet monitoring can
> compare hosts on their first live update with hosts that have been
> through several.
> 
> We want this because some bugs, like memory corruption, may only show up
> after several live updates in a row.
> 
> LUO already logs the number when it boots after a live update, but our
> collector can't rely on kernel logs from every host. Add it as
> incoming/liveupdate_num, next to the incoming state.
> 
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  Documentation/ABI/testing/sysfs-kernel-liveupdate | 9 +++++++++
>  Documentation/userspace-api/liveupdate.rst        | 2 ++
>  kernel/liveupdate/luo_core.c                      | 5 +++++
>  kernel/liveupdate/luo_internal.h                  | 2 ++
>  kernel/liveupdate/luo_sysfs.c                     | 8 ++++++++
>  5 files changed, 26 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> index 26f27c94990b..3d222c49d1f7 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
> +++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> @@ -24,6 +24,15 @@ Description:	read only
>  		the underlying KHO handover.
>  Users:		system monitoring
>  
> +What:		/sys/kernel/liveupdate/incoming/liveupdate_num
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		LUO sequence number passed by the previous kernel. Reads 0
> +		if no LUO state was handed over, 1 after the first live
> +		update in a sequence, and increments with each update.
> +Users:		system monitoring
> +
>  What:		/sys/kernel/liveupdate/incoming/sessions/count
>  What:		/sys/kernel/liveupdate/incoming/files/count
>  Date:		Dec 2026
> diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
> index d9d7b5f9a39b..1093406743d5 100644
> --- a/Documentation/userspace-api/liveupdate.rst
> +++ b/Documentation/userspace-api/liveupdate.rst
> @@ -50,6 +50,8 @@ Monitoring
>  
>  ``/sys/kernel/liveupdate/incoming`` allows monitoring of incoming session
>  and file retrievals without opening ``/dev/liveupdate``.
> +``incoming/liveupdate_num`` gives the LUO sequence number for the current
> +boot.
>  See Documentation/ABI/testing/sysfs-kernel-liveupdate for the sysfs ABI.
>  
>  See Also
> diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
> index 27289ad969d2..1f526b445453 100644
> --- a/kernel/liveupdate/luo_core.c
> +++ b/kernel/liveupdate/luo_core.c
> @@ -212,6 +212,11 @@ static int __init luo_late_startup(void)
>  }
>  late_initcall(luo_late_startup);
>  
> +u64 luo_liveupdate_num(void)
> +{
> +	return luo_global.liveupdate_num;
> +}
> +
>  /* Public Functions */
>  
>  /**
> diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
> index d25ea4be76b9..24e488d0614e 100644
> --- a/kernel/liveupdate/luo_internal.h
> +++ b/kernel/liveupdate/luo_internal.h
> @@ -118,6 +118,8 @@ struct luo_incoming {
>  
>  extern struct luo_incoming luo_incoming;
>  
> +u64 luo_liveupdate_num(void);
> +
>  static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
>  {
>  	struct luo_session *session;
> diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
> index ab3f0f84b49a..a3adb3a7aa5a 100644
> --- a/kernel/liveupdate/luo_sysfs.c
> +++ b/kernel/liveupdate/luo_sysfs.c
> @@ -23,8 +23,16 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
>  }
>  static struct kobj_attribute state_attr = __ATTR_RO(state);
>  
> +static ssize_t liveupdate_num_show(struct kobject *kobj,
> +				   struct kobj_attribute *attr, char *buf)
> +{
> +	return sysfs_emit(buf, "%llu\n", luo_liveupdate_num());
> +}
> +static struct kobj_attribute liveupdate_num_attr = __ATTR_RO(liveupdate_num);
> +
>  static struct attribute *incoming_attrs[] = {
>  	&state_attr.attr,
> +	&liveupdate_num_attr.attr,
>  	NULL
>  };
>  

-- 
Regards,
Mukesh Pilaniya

