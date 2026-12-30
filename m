Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622224;
	b=F9eDwJFGxqbz6oWt/ZaMU2HS6Ou0qVC7MmL5807mHcm/k16RmfpjhgMP7g9YvtTu0FDe
	 YbijGIFqNJZCwOIMWcBapdEPmpaZNO2TiccD0pgkSYcd3V8ZJBr0IkYsHwzjSYJZG2+Ef
	 /1TFPiiLkwQv5XP41gLx4CA5FcAFGqtGz8FWJSggR9wpzEdvztzTGM2r+rZoONeK7V3mw
	 mKcLrq9Uo38yYtRcPQMGvrMZg23fUCzlXWaAnDY/KSR81XsRWwqqrHBog3U1BwKhL3pRZ
	 ZmOt7i3vIhJZtpvvVdYuczRakgAc7CmGm3+UM+7QPmG4af5jj1PpBNpMobhUOiRCN3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622224;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
	b=lZT9qlAECU3/iiW73HZ7dTHC6KBRACL+9QVurA8cNNNB/vxTSrl+qZ+SHEtcT3PJZYao
	 w0EMDg5bvmcWeXJEcfZMaxws+UU7B260YSh5m0FlonMC5nsxqMUQhT/xozJ1Pn/wRzbAO
	 o/s/ID2ybKD9xmoW1pwq1XEQEZ91or/F9aZQNVkeRKcxreHoBHaj85g/LPwaQMX2/YYA0
	 6W/iophVfyqPIO0CuuwrZHF0LBIswYndOBhrh6+Rz5BI4BBP+DIMm79FzX3Q1GN4IjL/p
	 I6EsBifP64QGxomTbIVMZuZodpdrWrd6JLwGJVuMB645vmbi4b5SjsX0me3PDkqFytw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=feJcU1Z7;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F22606A686
	for <liveupdate@lists.linux.dev>; Wed, 30 Dec 2026 09:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F22606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=feJcU1Z7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622222;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
	b=feJcU1Z7CMijh2kNAuPbV3TWsG2f56bEB2qBs1eiRXi28+u/BjQyzw41upCL48ZvDm2V54
	KT6e02i0BezzOIxxexcal9dtuKmshErSYPBg6qJZGdOB2xPIzNH+cGjfbqWdutQmwWcH5D
	ngVfF+3mOFQHlbtnW1DQA18YCHK5178=
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com
 [209.85.215.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-1-iHTHZzK4Mhy_TMN2YLBlVQ-1; Wed, 30 Dec 2026 09:17:00 +0000
X-MC-Unique: iHTHZzK4Mhy_TMN2YLBlVQ-1
X-Mimecast-MFC-AGG-ID: iHTHZzK4Mhy_TMN2YLBlVQ_1798622220
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce18f535d81so3139685a12.3
        for <liveupdate@lists.linux.dev>; Wed, 30 Dec 2026 01:17:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622220; x=1799227020;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
        b=UYSQHPxm1XZmsTCtU4OoDKr3vdQWDfidHgl5Ed27rey9E19O4EE1c5Hyaq8VXuOKim
         9SgS5m8NKdWp7XcUYUJSKDjk+a8Zdi2LJp+5O5jLC/D74c1MDeS6CwXkRGfxuyJhuiD2
         JH5xeSfim8pb96ZYtfjgrAxFP728kH8M5E/RCL5JoRppO+8CqWRoz0dJUArUajq/+2Cs
         d7gb35CTF2TK0qsDhqaFGvDhLwGeZqS9uk6AfYV969Z96Up673K88USfZfpvzcxwOE6N
         a+U2I34SkY2eUZm+n7gRrEao5uLDft3yS6vKSLURv+VtjmEdjFBLSVkscghtrUoAOwHz
         17MA==
X-Forwarded-Encrypted: i=1; AL+hErHnrrd2i+80Pjhl3fi5Mw8axonjZeAOnZqcJqpDe4vzjdC7Cwhj4jBmebSIq+Ph+2KDAl03StvHsEGa@lists.linux.dev
X-Gm-Message-State: AB4q+uHegdbvbwU8U+94wsPnu8MO8uFBk5JX05AwqR4BJEtZr9F6rOOV
	IM1FgOpQVon8ydYEeJWd4oRcCDvmL5APDwRk4snPBir9ReB+AkinqMIfpBD3QYefz62dQ/N1UYv
	7nC8hg11c1TgS5wEs+hZpdUVqp4q6ZIxAiFiDnGq+XFQxPGf77O4zikmoWtJ18tQ=
X-Gm-Gg: AZFdTZdf/XxILPe9cPpdg9K/FH6Fl0IqK1567ke2+WsN3o1XWjKN+iI/9geC3ZjYWNk
	eC1eQdzQkI+LZ7f1geuHd0qOC5wMMj6uv+KoNVKIYu1eRjUExOCaRE4JPNe6nJGuZR/FFxWeg3c
	WAYNfJRDGOWPN024SxyX6C13wxqpONs3yGrlt+6Zk8Q/uGLWVnjUoA6B5CzPNG+20OdtSficeUn
	LseEH5VDF3JsVCYIpl7sMJQ8jDdqO906pgnL6E47LQ63aILFF+xZ7uk0GyhpDOpjBMNLkjVTsvU
	esih5hd4+k3ykx6XRKwu5Nnoum7EFtrB8ASxHfui4C2Ohi7ARU5iK1r5pByH0T9TC18P0zdpF/p
	C8yeTQSbKIq4wHZ660UL2iwWtBmX9vXvNr+7mNMZvr0RK7ZoGxfCRhEnTMs1sKF0FcFl/oM7IVA
	Q90FlEKrxcpBGqHrRvoFgpS7BfbP7weGvaVEuTyUd5qUCxXF9H9HVcvbQ=
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr17352693b3a.47.1798622219731;
        Wed, 30 Dec 2026 01:16:59 -0800 (PST)
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr17352674b3a.47.1798622219306;
        Wed, 30 Dec 2026 01:16:59 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm24893122b3a.37.2026.12.30.01.16.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:16:58 -0800 (PST)
Message-ID: <95ac1b67-5ee0-4475-8148-abff90c3b957@redhat.com>
Date: Wed, 30 Dec 2026 14:46:49 +0530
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
Subject: Re: [PATCH v4 1/8] kho: reclaim the metadata page left reserved after
 kexec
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
 <39349d86eec8884abdb57b536e71d4156ec73f30.1798561164.git.chris@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <39349d86eec8884abdb57b536e71d4156ec73f30.1798561164.git.chris@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 8KxdXBLvwV8WHwR96LZBqszkdTgU5CLiXd_zBV8QZ0I_1798622220
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 29/12/26 9:50 pm, Chris Down wrote:
> After a KHO kexec, the new kernel keeps the page holding the previous
> kernel's kexec metadata reserved for as long as it runs. It only needs
> the page once, since kho_in_kexec_metadata() copies the previous release
> and the kexec count out of it at boot, and nothing reads it again.
> 
> Free it with kho_restore_free() once copying is complete.
> 
> Tested-by: Breno Leitao <leitao@debian.org>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Pratyush Yadav (Google) <pratyush@kernel.org>
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  kernel/liveupdate/kho_core.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 055e0fa3e604..22e4d11052cc 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -1826,6 +1826,8 @@ static void __init kho_in_kexec_metadata(void)
>  
>  	pr_info("exec from: %s (count %u)\n",
>  		kho_in.previous_release, kho_in.kexec_count);
> +
> +	kho_restore_free(metadata);
>  }
>  
>  /*

-- 
Regards,
Mukesh Pilaniya

