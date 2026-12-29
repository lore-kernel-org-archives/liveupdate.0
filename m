Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556729;
	b=vwH6F4AXl1IrieUZhyWJGEOI2xO4MfEpIU6L8ZnB4+hEJXkKa1xjVp/EAITpaivDC8hj
	 XNZ+tNkweoJ6lnE0NuOsQFch0IfcYv6IRprKntEayNeqaoeOb/Kb0aCeWeXh8b32AdsUG
	 6GUM88W6x4N/kNQdM1LN9aiJx2Q/1cLHk28ecNTShxTBGC1YlxJy3Di0oQVsc1SVM66d2
	 MKWReWZphhfmbZLVaQwB8sxKVzfZDXmDJcrg//0KCK/fWXpottzytuwuoJ+eu9Hpe5GOF
	 A9VgQfM2ZJHG6jtdqyvu2bNm6dLEF3h8yRb8bUs52d9bRYlv78mC1W50nArVy4v6tfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uTHxtCrO7FOSULEpccPl9sfouG9eHsYWIpT7q3DSABE=;
	b=Jqfr38iuLB3zX48Kw6lmu1mJTSXVmGKsHKoPFrm8h7NhT1PmBnMSG7V/A3ehpC+pSbh/
	 QHZV90pycX0esUxGp50Ris6i96RIjjynOif4AA3fAg0UJkvfwBuLjHV0qP8nE4fxfIMNt
	 rMR8WRs7cIZgCkAkOlRVwX7Y4if+M90yAov7doAkuKqyHaKeKJEjBz8K8510S/lnzpPiS
	 AQOoqETfYlYnUqjSUY8Vcqm0QfCtpnvlmONluA9+hgHuoLdb4I1RR/LUjMItzuuTEaeVX
	 FR+O1GZu1J2hjWAQG95ClRit+5YxmQqPaDbbCWk8O/lRTWw/9myA0dVynI/B/yZAcnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A7zbkm1K;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97B0606A6A6
	for <liveupdate@lists.linux.dev>; Tue, 29 Dec 2026 15:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97B0606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A7zbkm1K
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so58919195e9.1
        for <liveupdate@lists.linux.dev>; Tue, 29 Dec 2026 07:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556727; x=1799161527; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uTHxtCrO7FOSULEpccPl9sfouG9eHsYWIpT7q3DSABE=;
        b=A7zbkm1K+0d1aQvjEq0Oc51mrhVkDvwi0BzSsQop/i06ix69GbqOPSswuGqiPcNZxf
         R4OzF2h6nYq9cHLANSPf6p86ExeVPJtZ4W1J1mNMwalLFNxV2n6aAyq+6mBVRQ7/A/za
         Xz69dH1FsVF+lnH7LAmKu7szl4WoLBCWZ5aH7RowcEJMUnCt8C2N0VIfZVwpVCuPt/jA
         WLDECVUiQTLJP43KrGZTgzZEfM0+KOOMnezLIYvLdTPxLONmPIbt5YAcYSdeVl0Yl9gY
         DTUxzoplXftgf5mWfKpCXSBknBLn8bQsF35+PLCCXk3blUtwSimeHZ6pW4elT1MYSh7L
         KQ/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556727; x=1799161527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uTHxtCrO7FOSULEpccPl9sfouG9eHsYWIpT7q3DSABE=;
        b=todhRNNFa95uD8Sy8ruXcRBmbq0e6vTCHORmixMufP5UkUdwXI6rPTYaA/x8E28l6+
         Ux6E2MbiTv6w/Db+sxLbQhzXzALMK8FRAkncEeyCHm3u0yWZX6PaKqHmVFmUz9j6nZAQ
         YNBNbddRHmwmtfDOALFkQfVnH4Xlgx5GX4jlJqTxIezf2l8iU4b4aWvBAj8sJB3kCpSe
         dPvZrx+Kk6lzwIkaNv371XolwHeXw8wzuQD84TfvLdgMGYIjKC3bg/9/Bh6Lk1W3RXHD
         60z+r+1ajbt0NM/42CgD0Ku52bw04JBW6+n0vmMAE80UeKe1SAMOb5rl1vkJaXYXUv7W
         tnAQ==
X-Forwarded-Encrypted: i=1; AL+hErGmS3EUp9AdeYobDFYqhCY9OUlfr71CRXiqhqpDyue7ijtgoyMXrU9881tLiNh6ESA39UKuiFcYpKAQ@lists.linux.dev
X-Gm-Message-State: AB4q+uEgC/X+mMRItFBLBR/IhPRqjoMvANEAJgeIKTwJvd9qupIqCs6a
	rZpQKrOw0lJd0Bzj+Oyc+5+pHbXx/y5GXOZERO4BBgSqcvTjt5TDjrXz
X-Gm-Gg: AZFdTZdHT6GFmEirIEB561/ZrUONMWJXdP4K5bKzaKSO8Z0xAbxbUzoiOx9bXw4JbF1
	cNBEnEvBlviU6KVyROinplaSJhS+Hdn+gJV/iC5sBQdknwvQfQAPkAiOHc3f09rLBnAfR5X/kUD
	dvo0ch/KMxC8cDdlBGyTAghm7ButrTTpOf/Ae0KkxUNlMB5GNnR96oy7xfdVbzwIdpbzFLM8u39
	oLRXZfYp5f9QTB1yEZpaYUfv5ekC0B04PZLSrM8G3Eej/9KMC0sUMd6A5IeWUI6ww/zCF6U7oqt
	kymB588nGclRzWN8C+vaNNZQKnr7k43iUrSENaR8xACrQIC5igMmiJaBt0afZasvqaq47T5twZI
	2rRxAZsQ0uJaHYlRXYavEBkfwLDegjrub1xqzpYV9y9/9lgyMUTZpXeZNIyJ74W+aeqyOc0hjEI
	8cDV8SeuFUiZK1afQ8/AGFPtttWlHI6dGCAlCWrxRIfhBEb3GIEGj3CHhgzUOWBvFA4cTsS72X5
	Ic15TRN7NCkR6v7u/mTk6eQaiRHPsH7df57fvwjSG4NOlC8HWXQJBDwDi4XJU2ByUALiNHVVWOF
	JdZZ8muZLgihGKQeobvTh1qFHLHqRue+emPgePtmSZpsNEeiY3xui9rYVk4rCvwqDfZqPSU09hz
	PaPsOU0GDzpfwjomIF87Wz77lE2sulBw/ulpJ2UTIdtWppxLpKq2qnU6z4LOSaJX3km7pY51dow
	==
X-Received: by 2002:a05:600c:1989:b0:4bd:9efd:c3c0 with SMTP id 5b1f17b1804b1-4bdcf80cfe1mr380875615e9.0.1798556727039;
        Tue, 29 Dec 2026 07:05:27 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm845813615e9.13.2026.12.29.07.05.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:26 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	liveupdate@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	regressions@lists.linux.dev,
	Chen Pei <cp0613@linux.alibaba.com>
Subject: [PATCH v2 2/2] of/fdt: warn when KHO data comes without its boot memory range
Date: Tue, 29 Dec 2026 17:05:05 +0200
Message-ID: <20261229150506.1644-3-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <20261229150506.1644-1-kazuruuni@gmail.com>
References: <20261229150506.1644-1-kazuruuni@gmail.com>
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

early_init_dt_check_kho() returns before kho_populate() when
"linux,kho-bootmem" is missing, so the compatible string is never
checked. A v7.3 kernel passes the range as "linux,kho-scratch". On
arm64, a kexec from v7.3 then boots as if from a cold boot, and the
preserved state is lost without a message.

Print a warning when "linux,kho-fdt" is present and
"linux,kho-bootmem" is not.

Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
 drivers/of/fdt.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/of/fdt.c b/drivers/of/fdt.c
index ecc923102..01c82770d 100644
--- a/drivers/of/fdt.c
+++ b/drivers/of/fdt.c
@@ -939,8 +939,10 @@ static void __init early_init_dt_check_kho(void)
 		return;
 
 	if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem",
-				      &bootmem_start, &bootmem_size))
+				      &bootmem_start, &bootmem_size)) {
+		pr_warn("linux,kho-fdt without linux,kho-bootmem, ignoring KHO data\n");
 		return;
+	}
 
 	kho_populate(fdt_start, fdt_size, bootmem_start, bootmem_size);
 }
-- 
2.43.0

