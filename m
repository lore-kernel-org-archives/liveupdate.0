Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576738;
	b=1FO4Piq783ex1/F0i3a3qTjxZ3bsQIvC0CvAehsEBM3ilOIapDo7crF19W//DK4xGBsa
	 ArADKBJnYCGVJgRihyRvS5fpRPaB7nKITihT9mQZmrA7xRh5LV/3/YeBNeX2+Cux00DYl
	 IYdSJzjEJD8vD2d3jgdqCMaItXYhLQgvVJAPPR0fw8oCZEYX7Q2gJJIzIyWEZHfpHoexS
	 S9f81YAVvogh+5N124cz6FyKX9koYO5sQEWGsIEYtHyQoi+oRyjT/DQmcdoPfeqzagUoI
	 xREZ6SmFNw1bCALkQ076Lr4xlwgrdCCTOB5gs7RVPseh3MX3LempHoXTJLO5A/Dy0uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=q+jb2pta1GVoe3GzOkVBJgpHqCd9tMWaVBAVR03my4g=;
	b=YWpbOPNkOvkdB+Kp3JAu0R6ukUuSeUjpge55fuEtgmt9peol5JNELSV2WutCqvRhR06R
	 hFs3SUUd9q16Vt4+smhQVGlCSBUy3gGV5Kh5EFRAh+lEgIYTja5xslKawG070yENDsMf6
	 Yz/5I/cpjPYfPwKnfwLXlho2CM5LQbBhR+8lA1y+BGzh2HAi3Jd24XUYWJ9c3gFxo2d1P
	 DQEf923Mw4eQ8xOhU0Ijk1d+R/tucooxNY6GLs7VWCHh+kAG6tZJ3oDPn5UIQnaWSlRXE
	 nmyip3JCxeOkNF9YPKKC6FLy+UBVFrCCD1K9JAmt1ewmdtqvkJr8ZOhny+dG4tUSPNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UqsF4RLN;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BB3606A32D
	for <liveupdate@lists.linux.dev>; Fri, 18 Dec 2026 06:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03BB3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UqsF4RLN
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so39305ad.1
        for <liveupdate@lists.linux.dev>; Thu, 17 Dec 2026 22:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797576737; x=1798181537; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q+jb2pta1GVoe3GzOkVBJgpHqCd9tMWaVBAVR03my4g=;
        b=UqsF4RLNXMnjuguBmKMvSL8Qfo25n3M5m5DUO0V/5PvWY/32SasMRSWQSHaInZd5pj
         +L7NtPQZBpFRzWw6Kabn0FfGoiJNUad3DZEPoYuuDScAGyXPJAmKYqR2DbcYQmgd/8Ub
         Tj5QIttEEBZHeeEJj9+rXFROD7LYcACJ97rhcnSxGQCLbsOLytpIWVN3/5TolV14D3XR
         0syopoTybb1k+aLt7U2yZ6tNz5IEuDNeKQpPg99PNOe1y1g3wG6/qliPlHsbjL6MaZ85
         DYmssDa9jtWahF9f7PCB7Rj5pJIkuZPsPEWOsEF+3LnSoM4cxiVHsvFhIIk6JUVfDDiF
         FDBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576737; x=1798181537;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q+jb2pta1GVoe3GzOkVBJgpHqCd9tMWaVBAVR03my4g=;
        b=HLoEHhcKcMgKJXSmZ3iqmnbt2uFNVHEiF0iADKmo5Tm3hzBjWayw71QQ2z7x9RG1P3
         tQYut+bInvN91mpp4YxToisIZ6V0BW2WSCOpTXlu1Rv/ByBC9z8lWOtP31XrxJRqhX9G
         zskfSzZrfdJReFNvFkzCYUMVXbFOD3GDYJzHbPGoHtp8/evAQBMd3yBel+0u3e2WI8sF
         YE107p59Z2Wq8VTIXWUOGBgmxw85tA/q+MHHj76OXYciBVvnAefudlce+eEtDyJPYcpK
         ZMq8uz3iNrkmfencGTqqQz8pGZSTyGfZ0psAnmy6NNUcT/dl+IG4YsFWeMO0qr2+Ho2K
         HDCA==
X-Forwarded-Encrypted: i=1; AL+hErF+feta47BGERBbJrKH8mtrYG/GYZgCNGpgYk4KF8N3x1H925ztEBSZ2MRIfDp8bZ1n1ImSO3EILQvg@lists.linux.dev
X-Gm-Message-State: AB4q+uGNd6drhlr6t0NjIvbl+mFDrTET6Z1HO8rZt1vFJVMOhFNmN3gs
	W6tDuvpAKyzblUt/UF5Da8R/ncuTrIZaYsb1sbigwbsSwcLipiWKxy4DtuzzRhYx2A==
X-Gm-Gg: AZFdTZccaxuPcHJJVV6NuM3gHYdUW8k5Mbg0/Bz+i8O7wtKpXrf5ejqxQm3kf8EtJ5P
	l3OVee842jZwjTnE3rugyOaUnUYmMAi/2iLDRxZJu1KNTOKuKd+bBTzBKpc3vLS5+m/pRnm3RcI
	e1FdbAH3i3HLH0Lja5iomX1VQs2pqzGLt6sIRj/5rbLVlZHx7g79r23wtDzMRLnSEGOqwzX6Hz4
	NtzeLFnt/iYoQm7FLPLRaUzuufI2rRtJ9Q29SvcziQ2CZLUz5Lh+z9drnoptsNOCk/Yqwsv+izz
	NhG7Br39zBtRs7FATB44pz72sVk2Gi472vd1BDjhIklLXuOwkKbOxxCZdvedwRbzYHDonzjNrxH
	M8G59ExhsKlJ8akBRj+qVIYzKh+X9fsY9GWk0VNGKUeqvcn5y0E+qhHwjUyrQeyyqKqNlYUfSPY
	JfCM/CZQ/wE6WGOoehfNZ+u7+wwO3EM2aPbXLouGEFWXYQsk2lEpON+asxHQ+x3hVwb3KbzpzxO
	E5nGF7JDRI4yDnW6nGSqR/uQ6e1Q7BYWDqXhqCGt8pcc1OHqpC6U9QnffZ9wNM0IGXZWSEwA07L
	hhTAe+9tzVVBQSSTixeFJfHJ/cfLEKr6pMxmTuKyFnpmtTROITxWOgHTCu0kfVukkz5AtizSgkk
	OCECSo32Ptuff
X-Received: by 2002:a17:903:196b:b0:2f1:b8a0:2230 with SMTP id d9443c01a7336-2f56d023e1emr891455ad.28.1797576736918;
        Thu, 17 Dec 2026 22:52:16 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc8213sm90527455ad.66.2026.12.17.22.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:52:16 -0800 (PST)
Date: Fri, 18 Dec 2026 06:52:07 +0000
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
Subject: Re: [PATCH v2 09/18] selftests/liveupdate: Run tests in
 subdirectories from run-vmtests.sh
Message-ID: <ayTYF9vwUoVnH6BV@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-10-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-10-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:28PM +0000, David Matlack wrote:
> Make run-vmtests.sh also run every test defined by a
> <dir>/<test>.vmtest.sh file, so that tests in subdirectories can be
> added without changing the list of tests in run-vmtests.sh.
> 
> Replace slashes in test names with underscores when naming log files,
> since such test names include the subdirectory.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
