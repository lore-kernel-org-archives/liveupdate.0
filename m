Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573216;
	b=Rk/PaBwERTy7Zw1ff3a0ZR7F3HHXTXx4TFnu+PTGYQrN/xMvqBRDENjDXPNpQYpdWk0f
	 +9qGEDK5qqxGBkfVE9nT3lu6ucP2n2OaZI4v0hIHKLR+6CF3A+Pj6HacNjV0Fe8Kl406y
	 p04kWJu7kAhaIr9aLgKGTHtWqXjNTxV0JC5h/GePI8CgS6+OeL7k3BSNAM7aiX7JdLpim
	 /klS1NZUhRBmM1jr8d6HbK3JKNRBEBWVAMRJy0lD4HtwwD+k3IRiCa+7lRO8XuElyh6gO
	 u0tmrTLUdDuSASGGFmwIkuzFOq0r572mP9h2T48ekqbs3pbRgoV0OBOyOfFeQBlx7+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=U+/R0ywgEN8NRa7lq9iU66WSahDCVtn0wFnauAVyDDQ=;
	b=s6ZbmNE46AAoNy3o3dqkJKiOlCzPPaiHjX7Wd+nxSq4YW1OWbW290pI9/McGNeIcKyCM
	 fSCFj2lZ7/EbULJJ+bAJGHkF+yZHoxhN1fUWk5LTLsv0WkeDGcgYmRTPx/qR2ql3LzYQm
	 BXYHca3+67nN0RH8lbUftj324D5ZUj4DE6XUrZtxx6KKEHF6pXyKqciClw4TSsGOKjVGg
	 v1ivFBQFMRgs/Dc2L6pM7jCqMOl4SoFIHTJ60x1A/agfdh4F1FrFzTZNrJhSqih8crc+X
	 GZQbFpt25Mnq78jnY1RbaWTkbYEfh25D5c/4zbYZR2JYFg1u+Nxfr7IFKJbuhiwSHkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FIMSoQAo;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55654606A31D
	for <liveupdate@lists.linux.dev>; Fri, 18 Dec 2026 05:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55654606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FIMSoQAo
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f429e7f22eso36695ad.1
        for <liveupdate@lists.linux.dev>; Thu, 17 Dec 2026 21:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797573215; x=1798178015; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U+/R0ywgEN8NRa7lq9iU66WSahDCVtn0wFnauAVyDDQ=;
        b=FIMSoQAoA7+Ey79sz0GX4Tfwf/Vh9omft6bjniSA4RoV+kgHCawRZRQ7vmj5ZX133Y
         XSGCY2icduu66tJaPBQjy89r7scPgGYDJTkdw3v23Ja0MrTz9fZdTfBPh0UZexP0XB7k
         asydl/tMvJsxeIxUx0GE94ZS6LhOdo+dN5DZFqcUVtPDmYmunjdGYXJ+21+ANBbLG495
         6btTbh6+Xs/+jrsSaLc8ELwr9ktBGDkLh1HdAvb0bCOk9jXYlz4NTi0JKv8wWw4O8WQr
         aCWCBJDcvJyEkepDfDB79HgsSu2j2coAx/cdjgbZoCEt2TXGsmcAcb9kP/rvB2ieWV5c
         MUqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573215; x=1798178015;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U+/R0ywgEN8NRa7lq9iU66WSahDCVtn0wFnauAVyDDQ=;
        b=OObCLUCggyu+GqAtGsYdQIRgY/0Xj+HDWPut4EJ/3VqqnK+BKrKT7Sow75qML7B7el
         qN975Ago6422T0z+lksOKYi6fgOwaOuCASuo1Sk2DjtzbGaW0Hcmn03MJlc3AS9j4Mrk
         aT1Q8mNPk6/2+e28UuIunpbcdgLd+53jPLAMnEkxJBcRIu3BGUhwIOJC/QrXFdU+6Jvl
         bn+pdtPiJo7BNqC2bj85yJLH9NjtBxSWlG/qIZZ2xJAM9CZgIQRw97QTonRHm7VUxCyl
         oZHHIP/CpVAZyTiO9IJzvqAh3c5c9BwEFhFDTMZNfGl+EdXSeHXz3cK72VizXiFURjpj
         8G3w==
X-Forwarded-Encrypted: i=1; AL+hErGzuU4K10E77lFClsCU/aQVZ/eDR9yYu4imDvf+CjK5QIpeKpV0Vq59KN0z9o3nx5eulQmXc74cJskb@lists.linux.dev
X-Gm-Message-State: AB4q+uEGNzQD+5v5gRA6W6yJ7mATepEWRwI9PDLNsJyatCt6yvFKdhgN
	yH37OFuVoGKj26v0MHq6kEyIP9XKSEI8GPR+5033zjTnrFpenz660koxM1nGzQ01UWjPAOVyhGd
	4uZ+GMA==
X-Gm-Gg: AZFdTZcgZPb+XXcJQCgwsYWDybgFrKH2I2ulmqXKaDorC489tn/QgiB7gnMxNR1aOX3
	2oT5w821MZxUX691F8KOeDn4Ke3L+YdPWQ5h84aM0pm0/8gBmRr0M/0KyGS8LN+idQmRe8o4Y8d
	Kn5d9++2kq5xGN49OUHxu6M74tE8DbPqHIeWfXyoKGfFJnHR14/jz2jryaN+Q1KBtUsH9OXOpTs
	XTd+LIv3tKM5YoaCMcl5ggOm50LS3Ld+4MoG/RwhKadgmPW4iwD5Kj658CEdy9Uv7yFG3PxvvMG
	PDo2Q6EG4HC6rN/a4Xj2X+Nzf/yu6IU2ceGFF4ys5DRjCL5LYU79CZmR5Cw80F0unAkEsPStLSu
	Rcssum6EYMv60TF0p315H+bRTZUoOY5kivnYqVFsqA1S7tp7qB7iqLINCs49X6teBNJVHJrcsq4
	fZoK/7sqO0LzN3oIbRFI2J1+/qXDCKD7DOdMygMtWwMBgHk0ZMEuwhIh4+BTUpo2z3/dUnau1nA
	Zuy/OJSsmRmqcQyj71dMSVbpQV7hbcr/yx4lUFbsJALartwXb9dPIoVwe3xImuDphWw42OVIvBH
	g5QsyZNL2rlpqtWTsFPh5eCoYKexJpojFp2hrbL5Mriwb9go250cRf2Zo52FC0/KiZ5O41cxUw3
	CXCNOe5MAOK2m
X-Received: by 2002:a17:903:b4c:b0:2d5:db38:8010 with SMTP id d9443c01a7336-2f568a30fa7mr1542205ad.15.1797573214734;
        Thu, 17 Dec 2026 21:53:34 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f22caada09sm667968b3a.55.2026.12.17.21.53.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:53:34 -0800 (PST)
Date: Fri, 18 Dec 2026 05:53:26 +0000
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
Subject: Re: [PATCH v2 05/18] selftests/liveupdate: Build vmtest.sh's
 binaries with the Makefile
Message-ID: <ayTKVmUhmP7lIQ-y@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-6-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-6-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:24PM +0000, David Matlack wrote:
> Build the test binary and the init process for vmtest.sh's initrds with
> the liveupdate selftests Makefile in NOLIBC=1 mode, rather than with
> separate compiler invocations in vmtest.sh. The build output goes into
> the workspace, and is removed first, since a workspace given with -w may
> be reused for another architecture.
> 
> This leaves a single description of how the tests are built, so that
> any kexec test added to the Makefile can also be run with vmtest.sh,
> including tests built from multiple source files. init is now built
> with the Makefile's CFLAGS rather than stripped and optimized for size,
> which doesn't matter for the initrd.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>

with -ffreestanding in patch 4

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
