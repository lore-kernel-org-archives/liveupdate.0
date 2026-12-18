Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573268;
	b=LdAxQt9qt+lC7kLwDw02oOX815n01HivxUu8RtYkgcNh1zkbol8Qg2EUVday97QwzOXs
	 2Z2w9mS6Qp1BpaOkllHqf7lrgL9hyRtwhgBijCyFnxeded4fI5W/8n/ihSmYiXVjeGCgt
	 z4PESTNmO1yuIlwP/7B+MWV7pxTG4X/osrHUxLoHZB8pPhFR7IcvrUeG9jQY2CVUj8W65
	 xRr0m/cVaF2qlphmBxZZLc5hHAI1OpOwebsM9txN8uWo+wZiKaRvsyWHmD/nh+I5tliJk
	 Y6CT2yASGHNTuW8TfKizJB6oRP3Vn3y4OXAPcsUFBgBbAePf4X16HngmLJlLAgSne+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JYUbuu1eb2X7tSFl/+HXqp+i4Eoyp3iHIO0EiygUXbE=;
	b=3xzstlKAUBNZahDzc5A+msj6NiOn5B8mU8xBZTpO9ddVRzstEkzFDmFSRz5XUuhVRJ+u
	 3/vrzr4ikruJ303Gf3orcl2fpea5+b2tfo7eCf79GmtadiEvgdRJO6PkkxeRglP8eMY9B
	 C3cWnYTx2kNI1mHSAC1LnDbZnKTnqdqUUq+P+R63oY1tHaYLJ27vk05yqmTOMmftP383O
	 bWbQN7FGP1e12JCSiJd6+LeMtzDMbfF7pCFckKHAOIFw9IZ87RuEyDKLGPCklEMP9j09Q
	 NhiZfKLUxEu+AABv17+O2dy9mxiZTAyJCQ7oBfFhS7Mp9+EHee7SIemBwU/htFoM6UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kOIdweB7;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D268606A339
	for <liveupdate@lists.linux.dev>; Fri, 18 Dec 2026 05:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D268606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kOIdweB7
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f048bc09d7so45135ad.0
        for <liveupdate@lists.linux.dev>; Thu, 17 Dec 2026 21:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797573267; x=1798178067; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JYUbuu1eb2X7tSFl/+HXqp+i4Eoyp3iHIO0EiygUXbE=;
        b=kOIdweB7k7S16EDhIZz74X/E3gOEfbsb+ISvwNDyOHF4d47tdTBhmeAXASQPeHycfm
         N98poI3QAfmoCgiViD6YVs/m3BPoyC/1aISG3W2KnrHz8/XdwwdsT799+ku/aPWTfE9M
         2rSsTM8H/Dp0ZfS0bbYB3vquONFwACg98HtsGQO3x97rZ2cqkNusRmu3BzzEjMavcMBW
         L4fTi49ujIUOP8rpBOJzbMzavPD7/+xsRXafIH2cC5PC9OAiu38SMhDLicFFq59hL3XI
         BKhtMSu+BUgw86DX+uj0l2BzbawkM2yLNCANEHy3H2bSvhTaovV8fG3cEb98v/+xAhHj
         aw1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573267; x=1798178067;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JYUbuu1eb2X7tSFl/+HXqp+i4Eoyp3iHIO0EiygUXbE=;
        b=k1t8Gpf4T7OhB0JDovdLRAAQy+SjYg1wdojbCT7QWL2a+tTbcuUKtk7xwaGHoIpvfp
         ys7fvfih+v3BfU54E92Pe+bDyVmWp2UWPCB5Q/HPKk+WbDHdcs3i3aqD6y6nlWAgtcsg
         NCd194FRirXmDwoWf2SLtdrHhwMgCIA0xLFezyIjJOR6rere1EyX9i0Vfr6B1Sh2hAWR
         FJ7A+aNao+nvr+TW+L/MMq6cBjSk2VeEzCsaigkoDJuJnfLH5l/H9raju6d23z6/JPEw
         Fdfc2YmAN1BamaFWgQEBbz9+JYh+ICpLkr7QYrgqt0MuujXzdIQUXkjUtDeRA4wK8Z+J
         yTcg==
X-Forwarded-Encrypted: i=1; AL+hErEEKjD+oxpWDwKDJm49U/dSe2z4bpINZELpnvovR++AIB4CjIywEp1amJO07YJKHoSTEIrWEZldAHmP@lists.linux.dev
X-Gm-Message-State: AB4q+uF9Zjzq+KjqDYIMdYheRtbaS9eeQzAGG7Mss+lV1/DGv8RK1JyX
	JTXIiGnCzwZoOxCRspSmuJjUB/r6TNNmz6k6W5prlmzjlZtOqAixPdvkcIa01bMYuw==
X-Gm-Gg: AZFdTZf+5z8IXcGP3DHkCpsY4JK/wzuO8Am8AaoJgD1jL/NN//JgHmoSZ2yT9eGkst4
	pC/i9iLm9NuvBAOhpKT5o6v7CarnzPeOObceEJFj6Y2XowQ4R2q1C65L9W+zgKvyUtQ97dGFFSi
	x0In8341Y/HKYQUzrx1AiaHdnTo9srmiT+BOBSyB3RkDe0Ns9MmG722y8ul59JHRXP2Av9P+J1B
	snNLdq5ZWDYlQRuMXjamFor/cgRqJ7y4IFrHkYgLLgGMbrB15jXDa+tKqvW4PfNkEPJeyLAPxaT
	SKi5LW0w7Lo+SmHIgcJPjksW0VVZg/YaS6E+4dkuv4DB3WeCcaJEN4pz/t7vGGzzbgLQwLDp+aY
	ycDEexaOyTpMbgEl7UQDR1mx2x5DzC0NSVUa1uPjz5H+lTYaA+vKqWInTBDy9a80gFqQ3rHOXOy
	Dw5vPfmyW34v/zRf3FdUba+7GoNzYC51ao32qOL9Wf49aVwqAW6TZZUmaaBwNYkRNUA4YtnpTry
	VZeSUJ7hQGDWPDFw3MOgQnWv0iWhwdqHeAS5RmuD97A5+g4lCMd1alNGWx0HHTbsAABrti0+L/5
	waVbmv/+EIzmZHIp5dEHDARp16jBhUJxghm3s36p+cf0EM01roEcIwBadfNhkgmbX/GCDVI8IAG
	oi2ud6o4PuJCK
X-Received: by 2002:a17:903:19ec:b0:2f5:3ac7:deca with SMTP id d9443c01a7336-2f567620a46mr1980525ad.13.1797573266831;
        Thu, 17 Dec 2026 21:54:26 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm90515155ad.9.2026.12.17.21.54.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:54:26 -0800 (PST)
Date: Fri, 18 Dec 2026 05:54:18 +0000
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
Subject: Re: [PATCH v2 06/18] selftests/liveupdate: Support test definitions
 in vmtest.sh
Message-ID: <ayTKiqFnLVqoKygA@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-7-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-7-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:25PM +0000, David Matlack wrote:
> Allow a test to be described by a <test>.vmtest.sh file, which
> vmtest.sh sources. A test definition can set the test binary to run and
> the arguments to pass to it, extra QEMU arguments, the QEMU timeout, and
> a host-side check to run after the test passes in the VM. vmtest.sh
> writes the arguments to /test_args in the initrds, and init passes them
> to the test binary in both stages.
> 
> This lets tests that need more than the default VM, e.g. a specific PCI
> topology, keep their setup out of vmtest.sh. Test definitions can also
> live in subdirectories, e.g. "vmtest.sh -T pci/root_port".
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
