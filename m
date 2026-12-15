Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371661;
	b=aMeXbRguXn/FKUCdNcq044DA3iJUhHPa9bsDl25HjhKynM9yWyiJQ5bTUGvj/rJMhfAo
	 YplhfjFsBqpe40mxbRNL6ugMyDXb/E+rft+3ccPHaNuQi2Cv+Lhq7whq0hn5eu14OuiKL
	 2XEd8GYUjh+Hkp0vSnFdhCm/8/yRxjyu8o/JsZPEs29fYckHQX0p83cgcqX+2MCh3LMHN
	 nDbAGv00GQNoqKpvOFjuTjohYxrPu29zmPrbP85ryzKJlDGl2Rk39f9FOT6Z4TELyHCJy
	 VMdDfs+HLCqxFi15VJutSb+hZli6Ms/29HW+PEzk2BDqQl+AsAOrIMJGxwr4wbzo2Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=k2SgRDAlEJngUqG5GO8lGZjXdvd0VgL/0PWiXW3PX8Q=;
	b=wqd6ZKo6bD4Xe3yAzckcfizZoroX5rnv+lo5mkbX6S9kaTMHihN6dJPrPauQshdZF8aV
	 du8eW+6KOBEYqm7RF2wPLMpfxTs7J+JGvZ+JOq0xAc3kyMxlWNp3rZgXhkZPjn56Ki80Z
	 BzdJ8I43ul7Khjk6QC5gbhUfqgp5VkJisr7onSNXjZ97eADu2KHPo2yPBAo2Y5F4QRSRH
	 93UaQkJ2pJJ2x6LF5LVGdLFuhDoBYdTOZKnr7YJKp/hjWtaG+eJAwEfuG4vGcn9ZXZ/rd
	 3iWgwKVVWx2XecAayrFyzX1UmP3pI1UiJrlLJjzFvKSqGt3Tx4X4D1oAD4w7DNGGlbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DdxmWxp2;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8C860A260E
	for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 21:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C8C860A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DdxmWxp2
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8643c5315b3so1397353a34.1
        for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 13:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371659; x=1797976459; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k2SgRDAlEJngUqG5GO8lGZjXdvd0VgL/0PWiXW3PX8Q=;
        b=DdxmWxp2+pUPJoAcBA5VfDcDMF97B0JFMg6sbUutJEMppaoP+aOI+xXk+dauSFNyDb
         64dG6qe9yp+6nJaOH7v4lzKXzaM9dbBYrcbG9WGQrrSFiN0JTpaT4+ltOjrQaHgFPkeW
         /NLW9EfWvGMIhW6+gn9YhbUQmz8Su2/ocr50Gk46ccx1U1bQM1eumVrcSB2lFXM/yWie
         lIMr6l7fK/o+jdv2D3R1Flc852a43Dqp+f6wm7vDtgCVFKRKs7YHRutmzMXoMxj1/3V9
         T5qT3zBQGX5zUks0QmbP/MzntzMLlrriP5RaHe63uoDWoraEMGrhribwU0XJ0IyIZOe6
         BZTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371659; x=1797976459;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k2SgRDAlEJngUqG5GO8lGZjXdvd0VgL/0PWiXW3PX8Q=;
        b=iylarCdh7sTFXtI6BIMC34rUjxYT2P8ctSunWnmCMJvQr5BjR/u8xCq97HbQ4/HhMa
         VXkJ5NIUcAfuw3+YKmxwzeMJs7LIfMqKWdjwgPN+/OFEmtmO37UwTGn0L9Ym+KD9VF+c
         thbYRkdy9RtD2JhV72zDE1kF8hl2apSCyJwtB5gpjxdvbAsG9cSt3qIZVJUYUGVTXQh3
         IyjfYg1az/XOBBLXii6WLCLUIZb2iPmOcV6canCUW/wDLI46Mn6kXb8rtXtZHooWIBIV
         rxyaklsZRN+xGhzOAJLygdzYTb45oGW1R13ArNBXsuXx5ZHZnxNIztcZMTgu4D3JDdvT
         baVA==
X-Forwarded-Encrypted: i=1; AL+hErEEgcX7Ge5NNillhQNdOH8/BMlpyte41BLwTJeT8vDxmpMHp5ZVIDSh2FT9PZhbbtSNgfjpKQUSuvR6@lists.linux.dev
X-Gm-Message-State: AB4q+uHpc536d06QLyIrxCHMZ2VNZVg3NJnenCgn3+GacuOPl3LKSTAQ
	iHYPE3PLTAv2vXgLSTo2R82dQrrB995F4ZoIFbGKvvp2NTec5bQ6lkK333m7hrbZYRcPAO+0ghT
	XOSJFQndvIScW3A==
X-Received: from iocou32-n2.prod.google.com ([2002:a05:6602:c320:20b0:9e0:f302:3530])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4207:b0:71b:2e57:16ee with SMTP id 006d021491bc7-71f6d180e11mr404002eaf.64.1797371659346;
 Tue, 15 Dec 2026 13:54:19 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:55 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Mailing-List: liveupdate@lists.linux.dev
List-Id: <liveupdate.lists.linux.dev>
List-Post: <mailto:liveupdate@lists.linux.dev>
List-Help: <mailto:liveupdate+help@lists.linux.dev>
List-Subscribe: <mailto:liveupdate+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:liveupdate+unsubscribe@lists.linux.dev>
List-Owner: <mailto:liveupdate+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-10-dmatlack@google.com>
Subject: [PATCH v3 09/20] PCI/ASPM: Save LTR state in the saved config store
From: David Matlack <dmatlack@google.com>
To: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: Alexander Graf <graf@amazon.com>, Alex Deucher <alexander.deucher@amd.com>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	David Matlack <dmatlack@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	"Oliver O'Halloran" <oohall@gmail.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Samiullah Khawaja <skhawaja@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simona Vetter <simona@ffwll.ch>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Save and restore the LTR maximum latency registers through the per-device
saved config store instead of a private pci_cap_saved_state buffer.

Reserve the DWORD by its configuration space offset during device setup,
in pci_reserve_ltr_state(), and keep accessing the registers a DWORD at
a time because some devices only support DWORD access to them.

No functional change intended, other than dropping the per-capability
error messages.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c       |  8 +-------
 drivers/pci/pci.h       |  1 +
 drivers/pci/pcie/aspm.c | 28 +++++++++++++---------------
 3 files changed, 15 insertions(+), 22 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index c8884ce2d2f6..555f6fb9ffb2 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -3779,15 +3779,9 @@ int pci_add_ext_cap_save_buffer(struct pci_dev *dev, u16 cap, unsigned int size)
  */
 void pci_allocate_cap_save_buffers(struct pci_dev *dev)
 {
-	int error;
-
 	pci_reserve_pcie_state(dev);
 	pci_reserve_pcix_state(dev);
-
-	error = pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_LTR,
-					    2 * sizeof(u16));
-	if (error)
-		pci_err(dev, "unable to allocate suspend buffer for LTR\n");
+	pci_reserve_ltr_state(dev);
 
 	pci_allocate_acs_save_buffer(dev);
 	pci_allocate_vc_save_buffers(dev);
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index ad0ae5fd0f14..df3ff5ea6e7d 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -1163,6 +1163,7 @@ int pcie_retrain_link(struct pci_dev *pdev, bool use_lt);
 
 /* ASPM-related functionality we need even without CONFIG_PCIEASPM */
 void pci_save_ltr_state(struct pci_dev *dev);
+void pci_reserve_ltr_state(struct pci_dev *dev);
 void pci_restore_ltr_state(struct pci_dev *dev);
 void pci_configure_aspm_l1ss(struct pci_dev *dev);
 void pci_save_aspm_l1ss_state(struct pci_dev *dev);
diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index ba096fb4d5a6..02185642b1fc 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -30,8 +30,6 @@
 void pci_save_ltr_state(struct pci_dev *dev)
 {
 	int ltr;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
 
 	if (!pci_is_pcie(dev))
 		return;
@@ -40,31 +38,31 @@ void pci_save_ltr_state(struct pci_dev *dev)
 	if (!ltr)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_LTR);
-	if (!save_state) {
-		pci_err(dev, "no suspend buffer for LTR; ASPM issues possible after resume\n");
+	/* Some broken devices only support dword access to LTR */
+	pci_saved_config_save_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT);
+}
+
+void pci_reserve_ltr_state(struct pci_dev *dev)
+{
+	int ltr;
+
+	ltr = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
+	if (!ltr)
 		return;
-	}
 
-	/* Some broken devices only support dword access to LTR */
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, cap);
+	pci_saved_config_reserve(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, sizeof(u32));
 }
 
 void pci_restore_ltr_state(struct pci_dev *dev)
 {
-	struct pci_cap_saved_state *save_state;
 	int ltr;
-	u32 *cap;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_LTR);
 	ltr = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
-	if (!save_state || !ltr)
+	if (!ltr)
 		return;
 
 	/* Some broken devices only support dword access to LTR */
-	cap = &save_state->cap.data[0];
-	pci_write_config_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, *cap);
+	pci_saved_config_restore_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT);
 }
 
 void pci_configure_aspm_l1ss(struct pci_dev *pdev)
-- 
2.98.0.rc1.299.g237ac43ce3-goog

