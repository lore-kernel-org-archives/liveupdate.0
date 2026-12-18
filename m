Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573631;
	b=FqKthCKDPLKFAlmtrYixVdtbSgK2duQHCvcaCiIn+RahjVQoEQEKq3ITpKKiPHni6zsG
	 Tx9wQXq1AUJeuqZOuvjEeDDKH7OiI5IrWDCbWosXUQpOL9Des+KKT9U4gh+EUjOjzWH4k
	 zKYPZtaHZFOxLPl27USzRQZfjcXNhMc2uosXGh4SZ00a74VCQ2ua1VutFAUFcYWaKeNCA
	 64CftNlN6mNqDkOWunMu3i1YRxdEJZ0uINXwDkigZPq3u1fJHFcHBmhQuZik42BTf1Q4R
	 P0xe+DiOouTOR+4iVRX6cq2ksvcAqcbeqmtZnCaxfgnu1Kvq51ZMqc/akXP2EvWAzJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=J4zSVJxnc6lX3PPCxziKynUG6lK7pRBLv8JuAHz8lxo=;
	b=G2zWvtv5bRnQWEHRpx0rtxBzassT+WSvU+tiRvNCgrW3Atyxw/XK3zxDDXOPQmTC74Hl
	 v+0jo2xSvXz6mw5S10ofictUgowBDOCdfDIi6aNLv8psNd4kWhSR/1IgpOqd/3UjNzHfw
	 e905nvYwO6oqN2buU/XrpyNzCSuwkyBq1GjmM09ugwJXxRnSgPRW4bDEAM7KXGGytp3YJ
	 GSSMiZjXmsaVl5G7KIWjJLNiDMdnMerCwL7UVRUkhQneuRRgSET2/WA5ShzD6yFmXq7z8
	 emZJj0VHtTkkPPU5SCTWGw3aFmYc445loRPZ/9sHeAuqJTovLpwE6M8OOqp6Y0dbxvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f43S5V3v;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7F0606A31D
	for <liveupdate@lists.linux.dev>; Fri, 18 Dec 2026 06:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE7F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f43S5V3v
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f048bc09d7so45315ad.0
        for <liveupdate@lists.linux.dev>; Thu, 17 Dec 2026 22:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797573630; x=1798178430; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J4zSVJxnc6lX3PPCxziKynUG6lK7pRBLv8JuAHz8lxo=;
        b=f43S5V3vnnHEfmz70C5vm5jklh8h2z5/Mvn2d7WIUyjQ5TO9RS7j0K2914KPijZXf+
         XwxRfvUdnB3yksA5IibtgP/ED5tQsjN+FUsy3pfDWCe/R7Gb1SgXrcS1YrLV2soTV32N
         pGEOHWrMyGICEnmYy1/NOHZjXSsRsM1Q9XuUe7H8S0OJqUrWEUmuxZ2atwDYnwLJZKKH
         IEwKePtuBOBRMcapRwWqigJsrB2+d9ktFQj23o2dugrH61KqW7sO8rIdnkHFCDemfk/K
         IQHR8xyq4bKYhSkyPnaRU+JmPyUSE3B/9cloFrkdtAnE0a3dmyH4SDvtrERlVqdKZ5KN
         8BnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573630; x=1798178430;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J4zSVJxnc6lX3PPCxziKynUG6lK7pRBLv8JuAHz8lxo=;
        b=nf7/EbEF5APsDmm9GxT5cte3O9kszQ3cLgkY2PNy8WQsJVqIZFx2x4CUisSwSEi66N
         7qPpVD+2c5NnTYoVFwfa4Wa9mONVJibLbj4LsKqskyiaeiQXhd08GGibbfOI2J/Wez3M
         mG/5tX/N4LR+RJ4q/YGmw72BFBZjAGbgbyB4v89DGbcfIRYwsaclxav31xK2bwyiFfWb
         2ji7t2YGbrFCGKHvwE8TCln+ckP0T2SWDsyod64zxyBa/xuJAXaisyUR0TkGSAoO2m8V
         O9seJQSPRl8njlYBsX0Qwg85zn2HLhZ037AC7N4v3r7gQ0aNYINHFp8A9tzaxjG1tKJZ
         fq1Q==
X-Forwarded-Encrypted: i=1; AL+hErFZ+lkR7ytCfp6unP8C3ic11CJdQrKkx+2Zukths+yq1hNVnlzt2Psrjjw48f8KuF2C1b8NQUA0DCpM@lists.linux.dev
X-Gm-Message-State: AB4q+uHRIAvaGZRitpCqHK86DdyNr92xm9IkmW5g+ww7nV4DwRapR0fu
	hbm07l8JCqDELy4R/UxNfupdCTs+hDcNpW2c2DYdhVLBwGo8l02/9zDWg80dXwhv4WJLBBIm3Oh
	NUeE19A==
X-Gm-Gg: AZFdTZc6dtcbd7VDsz7r5IvzvjWUkuhI4oZEsXhaMn2pKulauAo9E0jYxB6I/7HGOOt
	0VN8rZBmjczZWHhAPngY4L1fNj3d0BcRAc2itRveuujGvf2U0ESc9Dp2m4QNmxuLe+JlzMyBsPL
	J2mzoqseq5/ox05vUbPu36zLqMRDMZESm6URw6+j+U055/7O9klsfYHpbknqnXdUxDRLeuJ7UfS
	ZKuZm9IXirv2k0xj9xTENGxkodYFt3q81/aYx9lqq7zdB//yhykfFeeMVvDoCdtQz8Du4bzElN0
	XDpV6p/hphXLXI42xpdfQ0sGlPdmP7t2kxz+hPub26n/QpU8AgRQB0aWH3LOKsj2TrvKAca5T+N
	EYiQwp5f6Z8SOpnSgY0EDNmXeNkC/sNODvmDcG9UDbtPp7TPJHRMqtlxWkPhSfflT7x9n9mrQ+3
	sQM1Okt1w3K0xEwgAAal6zCIcpVohRrul8o1OAJ5Dus9FPUHBvxlqhfUQ6r3vlVymEipLiximbJ
	7cB4xOW1pWCZnrxH44MPw/mMEvT4VwfzlXh3KkBlCcxEZDHFKkVTZ8fkYmn2maeJ6EmEbRYxeDU
	Nc+ipQ3FlFjHfhy07hXwH8+fiocN64sa/vbYp27ntg8MyZgx3O98HJ5yehoGIXD+Sw+O3Ud2iGb
	ts+/s9SjMkpnd
X-Received: by 2002:a17:903:120b:b0:2f1:b846:7bf with SMTP id d9443c01a7336-2f568a45fb5mr1679455ad.25.1797573629638;
        Thu, 17 Dec 2026 22:00:29 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm86569635ad.16.2026.12.17.22.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:00:29 -0800 (PST)
Date: Fri, 18 Dec 2026 06:00:21 +0000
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
Subject: Re: [PATCH v2 07/18] selftests/liveupdate: Support kernel modules in
 vmtest.sh
Message-ID: <ayTL9dJHjI2yjp4f@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-8-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-8-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:26PM +0000, David Matlack wrote:
> Add TEST_MODULES to vmtest.sh test definitions. vmtest.sh builds the
> modules in the Makefile's TEST_GEN_MODS_DIR against the test kernel,
> and places the listed modules at the root of both kernels' initrds,
> where the test binary can load them.
> 
> The modules are built with MO= so that their build output goes into the
> workspace rather than the source tree. The kernel's own modules are
> built too, since external modules need Module.symvers.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
