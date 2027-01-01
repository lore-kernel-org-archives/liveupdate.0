Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798782956;
	b=NFMBGw7Qas2w1et/kaC9vx694zPMJFFBeg+ehhaA1lvYHVogqneZMoM+cfTucSGdpKVV
	 YEJcSxb10x8xYZ64Q+68Fkhc2NywjST8NPwRTpFUZ8SnajDWerWdI9FT1mSGq6qd2dKou
	 k+MbqPIVpdveF1NSYCgny7EEDOoYL/zPeExTwnhmIXXA0UvoYkUs9evro8vmTlC2o/YPy
	 ONIc/AbZ+09F7ZEcYVrSimVM2niBZ4DagkaVMmOPvfMD1MGBbVSyC9QltspX5Nt9/+Rfx
	 ZMODuhp/tcYa+bhv3lOKz3C9ewK4UDczjNujW81b6RbgaIpk8l1pQh+2ZOjvf6+yN4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=pmKDaWz+nNWoWMDA08rL0kzC3y4FRSmADmd0vBNrYWA=;
	b=L1qOowCQIoY0O4TRNEWiVlBXvjadKWHvUTxYhs1gYDbDC+QVhapH1xYc0K1KtP3l916d
	 UYOyiZ08UMZ8J2+JwEDt/5aolm9uLTpgsN2Mko8OAgdfoYOoX12U3wmAkrF6xBIRDY3CR
	 N4y++8vLWjDzguI0AzITlh40V+/iJquKXvrFTT0gfHltBt4uDxjiTWmf9tmrDpjK3+4Fs
	 do3gFLNPVw5L1H8eUNMC366LsKJ8hnh2iulNgAdTp6m9ijg7ltGz7RUtFOnwSwaZ2+0ZZ
	 2XvvABh6UjkEYPTOrmDCkTxGN5jpO9huLXnFMurJAJ3xkafuSDu6zDLezSW5Vk0BkYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=N6tC+zRN;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42F1E606A686
	for <liveupdate@lists.linux.dev>; Fri,  1 Jan 2027 05:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42F1E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=N6tC+zRN
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso55985315e9.3
        for <liveupdate@lists.linux.dev>; Thu, 31 Dec 2026 21:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798782954; x=1799387754; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pmKDaWz+nNWoWMDA08rL0kzC3y4FRSmADmd0vBNrYWA=;
        b=N6tC+zRNyyY2NcNA/XOoPJZjtVxZempwYlPNaz+0ot0yQ4J4onoj86nUDB0KjFSSQv
         4GhyBkEWwa9pIw+YRBk+aL6vCHeG7A7AwiasmibfNMxq1IUooD3reVbASYta4BUCUSu0
         yZ6S4axVDyFytrv5bTMHqfOKCwhSD3beKtQGg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798782954; x=1799387754;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pmKDaWz+nNWoWMDA08rL0kzC3y4FRSmADmd0vBNrYWA=;
        b=g10jguEld2phz8Biy3D6Fwroi4A1IRdSha7BdPaeZNDabAuPasKvbmZSRnk+1U37jc
         G2GYw75iqxzOydH7ou/t/EL3EAXtk8D9/VVAl1oKa3Am1Qk+xNuj5stg4gKBq37NFx9r
         /hiOE5LUqZgF6UuXnbvMa2C0tczMqaU/rcOemlKt6UAXh75IT5pjBfJgfMW/Iv0uwi1A
         0yaG7xNPASD7FLIatMLtnPSieDjLlpCgp9F39r4LB24e+FYNoY9chxfdg6OQpouiVKd2
         TYqAzIr6n2+s81LR9DEdP9yJazdjVBDXViTjW6Caco3bEOFLxdGqeGD3m7Xl4i4bUQab
         SCoQ==
X-Forwarded-Encrypted: i=1; AL+hErF5qRKrMJWCdnQU+9Rfu20akv6NlfdHz8Eqpyl3HkHO9bY4qIvgh8Na5B2oFf3mtSsYjEFLvLzcgjsl@lists.linux.dev
X-Gm-Message-State: AB4q+uHCMYKd5ybUSy/6vtMCVJ0i0ugop+oEUVB7u1gKTisZpmdLkz3R
	nCi/j261eoOpcwjCzuULsmUm7VZ0gFWPQpsun94qlRbMLQDNdHF3XEPmAMxhP2VKvI8=
X-Gm-Gg: AZFdTZf9uTynQcr5fauQzTlyaxXZtUjs31l+CawIsTpAf17VYu92WYKY9q1fehu+CTq
	E8vsYjNjAHmSooqumnZO06TUVpQXEZ8d4rjeVxX8eeZ6zMhVvIKT83e6dPPMQdq8pMKwdxAxLLV
	CfGlvnBx/LaBVDdb14XXXp+qwGkiJRtKtT2VN3yQJPWg1yUBBikWdhr4ddZrb+cM+UWPE6QVZ1N
	m0R2CCeRmbWDaaqijBfYoZKwI1eQLjYwDDq0wcFP0dkTp1tIIghH01/md8cmM9lIbz/I8OIVgoS
	Jurxar1i7vv2bP+kXUs7UglJTZUjWrls2JD0Wlh3glC972Uvccbb4PfBFow3rArKJ+/fHlIQ+NW
	m55Lea7+zuhxYT9EKy9uV6/HRIQ4vpv1KzISxQHR/SXsvrg2tIdRlKRanPa7Sby53WK9VLDLWKL
	RlC4Itk1ey/+955oc6QJNW/AX1GFVg78ioybY46mJrrpZJPOpSvBORaUANgJ+Ii/P/URNqHefAo
	py8TURpNZtptnBVLQHh19nYYpbRwiiLTPnDb2UOhKA7NSDURF56VHlSCm592kmlhu3oouB0KCjW
	Tz51Wtyd/PatnrSkC/1dWEuhr77vdqFU76rNP7OoqF3F81jrIaO0XLp+IfUxqwrQmttIguubwNm
	7imxdtBFYE2CaCAvqyoJVBhV7XZn5Qrs3d77lXIv2FW+FFQeJMb9M8DeowHH0uAInxrMEpzsalr
	lkTnJ5HZpew0eKqR2ZB/vF9mB+MP5hpZI8tcn7hldR82rfXRFrWcAc9rgrvkJkwyrG5+J/c4hxW
	lzun7XcHG/HgiKhrP/6GaulVawJyvFV
X-Received: by 2002:a05:600c:8708:b0:4bd:ac38:3db8 with SMTP id 5b1f17b1804b1-4bdcf8d62e6mr489444125e9.24.1798782954213;
        Thu, 31 Dec 2026 21:55:54 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc96c7b69sm338379225e9.3.2026.12.31.21.55.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:55:53 -0800 (PST)
Date: Fri, 1 Jan 2027 05:55:41 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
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
Subject: Re: [PATCH v4 5/8] kho: expose handover status in sysfs
Message-ID: <azc_3fgOq6G1aJuJ@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
 <179856772924.942462.14275840306563670068.b4-review@b4>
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
In-Reply-To: <179856772924.942462.14275840306563670068.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>Let's make this a bit more defensive. Only skip setting "failed" when
>both "linux,kho-fdt" and "linux,kho-bootmem" are absent:

Hmm, II wonder if it should only skip on linux,kho-fdt? Take the following
example:

1. A kernel that uses linux,kho-bootmem (eg. v7.4) does a kexec with KHO
   back to v7.3, which gets both properties.
2. v7.3 then does a kexec to a newer kernel without KHO. It removes
   linux,kho-fdt, but doesn't know about linux,kho-bootmem at all

I tried this with your version, and the last kernel reads "failed" even
though nothing was handed over to it. With only this check at the top the
result seems more correct:

    if (!of_get_flat_dt_prop(node, "linux,kho-fdt", NULL))
        return;

Does that sound reasonable to you?

Thanks and happy new year!

Chris
