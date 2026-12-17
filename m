Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535592;
	b=N2YJ2DuJKsRiRR4GvFs1KIM95aRox61MxUc9lfc+/GwfQolNqF33qmSoKDa2zcBc3iM5
	 SsrAmQr7WtgsjFUDov4eWR1bz89U9EkXBRUrkRx5GAZTAQJ2E2CN8UWGwrN/S+AZ1Jc8T
	 3nMkQdaqIiF9Ww1iOPwAzoK8p3p4GQJWUN0lb6Ss9IJRab2urr3+y5F0blI5Kh7f/varz
	 yeeTGyS4+ViPSBPDBEWXLexW5hxpNpgQDJ8SdOP2qB5GL4B5/311fx+i0S5tZv0Z4q4An
	 QnE5vMk7iSpMDKl0KDfRV0ACehnZX2SbyDsov5dU9EfuJbQGQqh7FZ+2cY9dCfXevjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=u6Ok1Ceg3BGT4oSqk+ZkUGmTSJdUt7i4HyG3dxtEAPE=;
	b=dDnCQhf6OXYHXWbwiS5LMQajp3Z7HMX0rZedlWUfMVozgXCmys/lcZOzNXjw3ZrHObMX
	 7Id/cnJ/zcl3s7SFOXbeeZPLIfaGC0tdwytSjlYuKB5lFe835thIEcxFwWbtWDRYuSgAO
	 HBW0kUpg7IUDUZmcu0x+lbN3CSGdQ635AMP/TVcfBXi1E8howiBEv/2qPmbaX5p6fSVgs
	 bFqafRXTHkYn/7F4OexLkdqbLKLvweg+16IxCJPZ7i/4vv9B8YKmw77JbqLVZuJCFcF7w
	 CKC6nYiL2Nymg8zllCgJfOoPl76/6X+pvmDnmm7OHVbJS+DRJ0FQtsAxOw6VsvMyoOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZBZaIkbN;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94987606A6AC
	for <liveupdate@lists.linux.dev>; Thu, 17 Dec 2026 19:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94987606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZBZaIkbN
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f146d5607aso18385ad.0
        for <liveupdate@lists.linux.dev>; Thu, 17 Dec 2026 11:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797535592; x=1798140392; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u6Ok1Ceg3BGT4oSqk+ZkUGmTSJdUt7i4HyG3dxtEAPE=;
        b=ZBZaIkbNoy0NF/PuRp39Os0d6EdQp2O3CLnrlnmPmySjOF7mj523/rMU4uetYYJglS
         MgpKe1Axqw+Ju+PDBbeLRmrx2IwygyO52ZH20WLVGaGVIEajlBD4usZS+Yhb7LGWichb
         260kqXAyQU2bHG/pWGm6ARg3zAbM2jyCIz1ofb6HUM9WIspzTu77++cEkcdQxN7hEIQn
         LRp6yTyhhTA5MQmpI4MJIoP2UlNzv4RYvsbWT7lqHkv5VZT7Q/tvZ2kQsgOJkng2VExr
         h3HyNSP31KMcXGzV6sduGlckU5jg66MLJLz8DSS+auzR34xVmArY4H/cM13sXmYa8Ww7
         J1RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535592; x=1798140392;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u6Ok1Ceg3BGT4oSqk+ZkUGmTSJdUt7i4HyG3dxtEAPE=;
        b=uFpumWGQ9LQfwalsluoR/g4QkIIjpQj6a24Tu03ZK1KLi5pfgNeF8d6IrVWA8ezj3b
         kQ51vciIPrTJSiK+2DEwwodBSh+G52IRLYGtQDfKZEMtBUPL0Uqz1uJuT4L+kBHyMrdC
         3N/yeICe7HPfaUCEea3N6fcm+vQ0mnBGsUEbH/Y6Os6iHuMCzIGsqBvTPaOyxXjlH8AX
         s833c5hP5ZsnaIuTfF5GTeraLuxnyWKo34fmK5CKz6YBcFuPKIy5OdKNq9JfiHuAoO59
         JYol3YpXfmZ1JECw37Al7L/ix7p11FJVApZBNCisQtGo0SyLro8X9OVlcf4sDh8v/VQ0
         FcNw==
X-Forwarded-Encrypted: i=1; AL+hErECAdyY5c3J/sOD7A8BHAyBF/Z5seH6sU/zV3OisTQmXlJaop5czRODthSpUE/JI6P1jX9wVC1dpjWx@lists.linux.dev
X-Gm-Message-State: AB4q+uG6bN7CE4dlTHcj7Y50l2KBQhbFJa9TekwXwQgIP/XC8ZxtkVB9
	saTYC/LsO2XIu/IYK5lS4ZE+KnIQ9ay95EcsIPo8j+UZPAKmwEciwxih0YaE60l20w==
X-Gm-Gg: AZFdTZdsRzHraVS5JtF8cyrulbwt6ZMYkET6DDWC1HRcuoeAZqCbq43fTcVBZyN0+PN
	ao0EsnA1Kmy1hlAr9l3bXR2Bh31jIkK5VeyE4ls2JNdNueHMoalBOrR+2NbeWvDNfYSFCfzIS/h
	auzYMlhrYeqNzscc8edb1PmbDHTW5K9e+jrHw57aXXBOZIYmtyHa+KY1r2yLYD9MxbZw04OFHOu
	6HUjm7Ljv/OmTSLYm28bu5DgapeRL+i5uAIW0vsxlK2tXO8cYkzdO+DOqgIP9LR6jVOrkgG90VD
	2opjgxqKw9lJ3mqHXW90PJoqrY7LYkt9+I6iwyTt8mQT0OoCF8QmUkTv815t5tvw05tyzL/DhIJ
	Y2ZLZVZIMJOKtEOUXdAiyUPPaQN+qgUzGcys6LRIbdsZ9975Er1Re6BEcos7cWpJZPtVWAF1L0b
	yo8nVDJ1uPUlGMe6dN8jhBr9F1OiqhAllnKXhcTGYQ57hKG8c9u2Vbs270FplNn0S9WxPODWtHd
	zizQZPx9mjNROUxnX1skSuidoZPNUg/flQj2wR+oI1QAge/weOlz4qq78pvhk8sXBbEfhqj0H+/
	eD8CftiUClR2WNEVINzyyY8DbuzgquaFknqG72qD7bL1HSQvVu7encrYJcBJgPks3kc2ta6m3ad
	9oJ/IWsAnymShXw==
X-Received: by 2002:a17:903:32c5:b0:2f5:4c3d:de6d with SMTP id d9443c01a7336-2f56723de63mr523525ad.18.1797535591389;
        Thu, 17 Dec 2026 11:26:31 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e13sm17413905a91.5.2026.12.17.11.26.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:26:31 -0800 (PST)
Date: Thu, 17 Dec 2026 19:26:22 +0000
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
Subject: Re: [PATCH v2 03/18] selftests/liveupdate: Build objects in $(OUTPUT)
Message-ID: <ayQ3XpRDQaapCKli@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-4-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-4-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:22PM +0000, David Matlack wrote:
> Build the objects of the test programs in $(OUTPUT), next to the
> programs, rather than in the source directory.
> 
> The programs depend on %.o, which is relative to the source directory,
> so make builds the objects there with its implicit rule even when
> building with O= or OUTPUT=. Make the programs depend on
> $(OUTPUT)/%.o instead, and add an explicit rule for it that also
> creates the object's directory, so that programs can live in
> subdirectories.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
