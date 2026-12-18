Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576686;
	b=XyCqwmeBngBxg7BwRlubxI1GNE4Qorkc+vm5sx3noIsEDrAbRGIZBcbG2w6/p94Aqu6M
	 zI8JSGBrrFSF2VbK6VqIxHhlU4wEt7F6e16qZp2HJPu8gxMQMFlEPMydeNusSIM2X2KOK
	 mNmaar2MFNzmm/+7lWlWGheJYV7Xn9ahO3VxpBZDK3iA4fmpJwVYfzDcEi4kCDQF2AGuE
	 XHYyFZjuEKpiQsQo+W12fvGa9G1LQ/HztBPf5Ifp9f4S2mgZl9AA+KRWCFQTQOOxfXtsF
	 g+l2pWmSnTy0PMhg9OOrGysFMhjGlPdc80faLSKksKmgeAMKntkJrsMYUjQqsShzYgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=G16XhcUGUmDy2fooXTz92zG97gkTB6qAvR6n9WU8iGo=;
	b=2DtJsUCUEsEfsF1/uzlLCd0QkCOHKGR0XY+LQ64DSrrJ4hUO2Op6l8RzZi0Bl9OnouDn
	 QTVpTFYdijJY8VBKLcvx90bYLxBTAQnXfbWqNgXusUIbjYJEiSlsqugNOWKl5bSaFfPen
	 ol5ixqnSOY04xyhphW3NvBHK6HeHSH69jus7pX68sfz0DgoIoGHKP8MyngQqV5+R1Fy07
	 BZlR2zGIjhBdcBsyMJ+ndjB49ARkm0Qh8yq4JM1xtGWr7Lstizd71mXCaStxWgMmKxZiE
	 uFWh2XFWjEiddK/b4gNPuscsEM5W16aFqNlPbzN/5sPpl8mDOvU9tWY1C6RS5v/wNYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KadXZHVX;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB78C606A32F
	for <liveupdate@lists.linux.dev>; Fri, 18 Dec 2026 06:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB78C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KadXZHVX
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so39115ad.1
        for <liveupdate@lists.linux.dev>; Thu, 17 Dec 2026 22:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797576685; x=1798181485; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G16XhcUGUmDy2fooXTz92zG97gkTB6qAvR6n9WU8iGo=;
        b=KadXZHVXya7F+EBRet24X9Te4GGyRIrMihmp2z+QvWEZvDTxzMohnYzspOYqjeMxXe
         nr27EUNe2MqIFEhtJjJJjz6uRtk+YBuXJgtbcGFzaMXXfpdEARIyaBx1HpsSFfXmV6vs
         LT4RiCQ1OY9LlEi9tCqJghoqsODcryGeAF0C5IwlZJvz91j8273g6dtz/42EoznUILiC
         nKrsdTizwPVFP8Y3q1zJ+zbUgWyLVd8n8h6jeRGvrRpPraZ+ijLtGjOmHu12UrUNHgtW
         HCo6totkOS6WhwSmHRaoek9ApiKnntGqoyCBGVCcCI9SRVQr4ofXFSWE48ki7HkZEfdX
         swnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576685; x=1798181485;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G16XhcUGUmDy2fooXTz92zG97gkTB6qAvR6n9WU8iGo=;
        b=0FLaxt8aPA5HWwLqe8sMVaAv26VYzV1WYCvvfNr1xAEVO4ushW50q1HgafJme8SBJ1
         eg+q0bemuEkcc5teCnaHl+P4GE0y+Cd1aQr7LXb7fCm5x3Zi2NQmMoTZSuOEAerrP1us
         3rTPP9LVR1eWCcD8rb/U3E3HKrPoCezS2a5LEEKjRCWDzb0r/DvCzwUhO0Hj7FoKvxZg
         gpClPdAxpAdQn+Ea0lNlv6iFS6WucXjyLpD8zEt4SLPo1BwZSMWpjwxsem/YeQI47P86
         zfaweD17jJA/yRgyEK+V/8c2xu7HrrCnJl/BzywgvvMwDedlT9uWlX1gpQcDaufGFdtM
         ICew==
X-Forwarded-Encrypted: i=1; AL+hErETiusfx2oiRWi0s1T4FxKM3/x6maKsfUQxWKTlTDfbIiKhP6rdiBylAQ+pNiaL4urQgBicb5Fq3JIG@lists.linux.dev
X-Gm-Message-State: AB4q+uH59SSQlCzOr0vwAMJfK20VJNOikm25bNfsEsmH6QaPnRFr6N75
	wkhvdPwum4iorXkyzt2z2Y04F6wE61mS5lZ1ANaYvgYcWnHTy5nsGxzWSJwSeShSvw==
X-Gm-Gg: AZFdTZfzuWaZpCbwLNAEg70IFMa3ZGcUY2uTc/2RD3fBEJbP487Vd5ybVIufz4vn9+l
	B+bAhHCsfFN+XHpP0u5FKOH5aZMjHvVskI5l9LFZVQZWy5m9hhyskVl4V8cw+ljEHhCptJmCTQA
	i53nXsUXCq4P01H8Yzk5e6owBf4xo7ryoN1lTkZPqnv0SJmvOwJV7DG/m8bqHc34DWMHKSlX4wI
	zX0b81tNH8mMBer2U4J1X7tocJWaZVPK2GDo3hs/n/JDEC0a6iceR0g2PpjfhC0f/wpf5EHfWA8
	TRzxWkW0nn0PyQ9VecOjl3CVwh6jVf6JofVPlI8Bj8DWjzbTEAMsRV8sYGRpHyNETn/PD1qhFWt
	O7mvTgZyQSFUd6XSArw7a8gS10aRBQePvdQHoMspcjdsJN5ghAXlC6N2jdQfJPa6Pm/u8r/B5Iu
	aMjdSq9guy0tWBavS77PpX6Sgi+9yBfzQGbQGVIZut7Zhuy3JiuCCZWKpmjAOjHqFIc16NTNrWB
	dJ+xUo/gXmbOnON2s730+E5K1ZiflzL+RhxagBabaM1Mx5hx9CPdmQ8HUlpBj/2fe7h1r9LH3P2
	ymO+DNYXYIsjQcIxDSkrBK908XHM/sx9YurN+oF/xX3/5bk/QOjXK9CZeanAi9xzSIMDe8V4ZzA
	jUe8EckdALRwP
X-Received: by 2002:a17:903:1a4d:b0:2f5:4ba0:7faa with SMTP id d9443c01a7336-2f56d05263emr899325ad.31.1797576684308;
        Thu, 17 Dec 2026 22:51:24 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a2928esm88948045ad.12.2026.12.17.22.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:51:23 -0800 (PST)
Date: Fri, 18 Dec 2026 06:51:15 +0000
From: Pranjal Shrivastava <praan@google.com>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jordan Richards <jordanrichards@google.com>,
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>,
	Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 08/18] selftests/liveupdate: Support a different
 command line for each kernel
Message-ID: <ayTX4x36NN84tyFw@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-9-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-9-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:27PM +0000, David Matlack wrote:
> Add TEST_CMDLINE_STAGE1 and TEST_CMDLINE_STAGE2 to vmtest.sh test
> definitions, which are only passed to the first and the kexec'd kernel
> respectively.
> 
> When either is set, vmtest.sh writes the kexec'd kernel's full command
> line to /cmdline_stage2 in the first kernel's initrd, and init uses it
> instead of the current command line. This lets tests check how the next
> kernel handles preserved state that was set up under a different
> configuration.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  tools/testing/selftests/liveupdate/init.c    | 33 ++++++++++++++------
>  tools/testing/selftests/liveupdate/vmtest.sh | 26 ++++++++++++---
>  2 files changed, 46 insertions(+), 13 deletions(-)
> 
> diff --git a/tools/testing/selftests/liveupdate/init.c b/tools/testing/selftests/liveupdate/init.c
> index bcb401295801..45abf45c206c 100644
> --- a/tools/testing/selftests/liveupdate/init.c
> +++ b/tools/testing/selftests/liveupdate/init.c
> @@ -21,6 +21,7 @@
>  #define TEST_BINARY "/test_binary"
>  #define TEST_ARGS "/test_args"
>  #define MAX_TEST_ARGS 32
> +#define CMDLINE_STAGE2 "/cmdline_stage2"
>  
>  static int mount_filesystems(void)
>  {
> @@ -50,21 +51,22 @@ static long kexec_file_load(int kernel_fd, int initrd_fd,
>  		       cmdline, flags);
>  }
>  
> -static int kexec_load(void)
> +/*
> + * Read the kexec'd kernel's command line from CMDLINE_STAGE2 if it exists, or
> + * reuse the current command line otherwise.
> + */
> +static int read_cmdline_stage2(char *cmdline, size_t size)
>  {
> -	char cmdline[COMMAND_LINE_SIZE];
> -	int kernel_fd, initrd_fd, err;
>  	ssize_t len;
>  	int fd;
>  
> -	fd = open("/proc/cmdline", O_RDONLY);
> -	if (fd < 0) {
> -		fprintf(stderr, "INIT: Failed to read /proc/cmdline\n");
> -
> +	fd = open(CMDLINE_STAGE2, O_RDONLY);
> +	if (fd < 0)
> +		fd = open("/proc/cmdline", O_RDONLY);
> +	if (fd < 0)
>  		return -1;
> -	}
>  
> -	len = read(fd, cmdline, sizeof(cmdline) - 1);
> +	len = read(fd, cmdline, size - 1);

Should we only fall back to /proc/cmdline when errno == ENOENT?
Otherwise a real open() failure on CMDLINE_STAGE2 silently boots 
stage 2 with stage 1's command line instead of failing?

Also, to match the truncation fix planned for read_test_args(), let's 
fail if the command line (plus " luo_stage=2") doesn't fit in the buffer
instead of silently truncating it via read()/strncat().

With those addressed:

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
