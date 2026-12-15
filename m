Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371664;
	b=QgZxW01KgnXyLeZODewXiBTWHhPXNy9gZN1zQQUG4lDGqWI0BRkSMmJ1XXJVw6ls9zH2
	 vMatXmFx8xuwC+sq8m1qMYfqD+002gry2nM+7W6GSTlLyvn8nwdMhrNk3GylTdHLa2gKl
	 aW/XdGwFvs58QDHbD0bZLFT+KrT9a9Pj5bS0uccTxzpQIzai9qEQehnEenFyyebNel6od
	 fLeEdCmNz319+5K80a4ssVv52Si9FuuPK2sa4wvQWc3VT1S8Fu2CMxgK1/uzGqBmjPzBw
	 A/PXfpX24ieg+Y99gqr0XeqdenLYfdtFK9vPKkDwbCyF0vjiTksPbbK1pW+gVVuYkPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oaJkEXB8Iuwc9RJF1X5HoLegsuqLA/Aq+MrYUmgZ0VQ=;
	b=rwJj6VNxFZt649Xzgr1vR2/tkOlJXjhbzarDcB3PaLFFxTsQK5YDQJcmRQPb0fCbIGbT
	 mKX0sHVZaBFi5aMcVVjPyhBUi4EY4e0D56lH25Ena7PiJT1mBc/26ePixhfBofpZDjHcx
	 cSxQoXDG6zYJ74lO2HN556hQwZfzxwYx20lRqZmew85pVr9X2vgvTdln2nlqpCtEc1lNV
	 H1oFnfnjPIYa7N4YdxvVHOYfh08nEN215ve+DyFe4l9vjtkgo9B2RR9gSSWG1mc+3ZV7x
	 oCgIbr73mArMUZp8uGFFzeRWt3j/2228WlRlSGtT/1g+ZSaEZkNMBhMRpjQrIq2c9Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GMjDXxSf;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E281060A5BC5
	for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 21:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E281060A5BC5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GMjDXxSf
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71f0c240aeeso249349eaf.2
        for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 13:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371663; x=1797976463; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oaJkEXB8Iuwc9RJF1X5HoLegsuqLA/Aq+MrYUmgZ0VQ=;
        b=GMjDXxSfKR6vtwdKoXINgtoHWkSKA3v45f+WsGD3IFJ1HYiMd5g88uzOYgnBLPY6qA
         Ti0lBXYJXvkmYN8ZjJeiJviITGH1QQK4JvD3ccBkY46xgG6XO6kIUoKU3kbr/EV4+DSw
         QV6DN/mzpmtat1UA9ETtNovKeAuJAUJf3pbpfF7pVQlHaOqbKdydtuUmdaDx4uIlVR1R
         ScrkCOPVJTsMV99yqLT8h4RsboCnAFofeGOxboUMxtRoU86ln7bSMXwFi5HzPEYNvEJl
         QZYS1u+PX3tgWTMuwJC8z2scRFzRp9Wl5PpQH4LtHGUcGgSDHJhxcHrzIbNEpcEKBKnl
         xoLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371663; x=1797976463;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oaJkEXB8Iuwc9RJF1X5HoLegsuqLA/Aq+MrYUmgZ0VQ=;
        b=DqKN8FcD0ZYostX1zkOBbcgjW9GiCV5DyQ3mju6PX6+2Olnk3uTWImtCY9TuCHwGfi
         amlkNbgxLUuJLDSpCsIgxWuIwtECjw+swo8FnlkQQ4AizvADscaSZbzJ6jB6FGCY/Mdw
         BWme53ieM25FDA7t4JWyfAM8H4TT7OVnx/okgTADXkDINv2XISmEkgYxzuDeIFDzisNf
         Mdcs/J6cr59SKFLUQV4OYU1tBXrIhiE1jEtH1PHrdk18gR+IHDRQ8rdDWJT0oTGE35rf
         YgFASIElOfIjzbJVQEtD39Tk56C7UiqtsAcfRc3tU5NUUgSwnrxYXuQtdVOvRCoSAsjb
         o9KQ==
X-Forwarded-Encrypted: i=1; AL+hErH5UmKIbCuUSYa8c2NhpCZ0pS87KAcd36Yz4ywYehu2vpYR47kNUp4RdLpgKMupGc6VkOnTOYk0NULZ@lists.linux.dev
X-Gm-Message-State: AB4q+uGB3VpitdGRxzqxTJBSgzZOY1CD3p5Jvz/TY61w7rlKubxcJpk3
	oBI6ZOIP6jm6mTy+PiJlffs6M8J90FmBBWwJSHxVG4RyTZXmrD1+Nr+0zxU+3Rh+QgedxguNt1u
	r9S2rgGXfwL9Blg==
X-Received: from iovs22.prod.google.com ([2002:a05:6602:2bd6:b0:9e9:e318:2af9])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:e18:b0:71a:fb85:d073 with SMTP id 006d021491bc7-71ff902cf91mr46795eaf.85.1797371662743;
 Tue, 15 Dec 2026 13:54:22 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:58 +0000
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
Message-ID: <20261215215406.985352-13-dmatlack@google.com>
Subject: [PATCH v3 12/20] PCI/PTM: Save PTM state in the saved config store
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

Save and restore the PTM Control register through the per-device saved
config store instead of a private pci_cap_saved_state buffer.

Reserve the register in pci_reserve_ptm_state(), called from
pci_ptm_init(). pci_ptm_init() ignored allocation failure of the old
buffer; a failure to allocate the store is now reported once during
device setup.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pcie/ptm.c | 33 ++++++++++-----------------------
 1 file changed, 10 insertions(+), 23 deletions(-)

diff --git a/drivers/pci/pcie/ptm.c b/drivers/pci/pcie/ptm.c
index bd3bd39f6372..b932d0b40b04 100644
--- a/drivers/pci/pcie/ptm.c
+++ b/drivers/pci/pcie/ptm.c
@@ -34,6 +34,11 @@ static struct pci_dev *pci_upstream_ptm(struct pci_dev *dev)
 	return NULL;
 }
 
+static void pci_reserve_ptm_state(struct pci_dev *dev)
+{
+	pci_saved_config_reserve(dev, dev->ptm_cap + PCI_PTM_CTRL, sizeof(u32));
+}
+
 /*
  * Find the PTM Capability (if present) and extract the information we need
  * to use it.
@@ -53,7 +58,7 @@ void pci_ptm_init(struct pci_dev *dev)
 
 	dev->ptm_cap = ptm;
 	atomic_set(&dev->ptm_enable_cnt, 0);
-	pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_PTM, sizeof(u32));
+	pci_reserve_ptm_state(dev);
 
 	pci_read_config_dword(dev, ptm + PCI_PTM_CAP, &cap);
 	dev->ptm_granularity = FIELD_GET(PCI_PTM_GRANULARITY_MASK, cap);
@@ -90,36 +95,18 @@ void pci_ptm_init(struct pci_dev *dev)
 
 void pci_save_ptm_state(struct pci_dev *dev)
 {
-	u16 ptm = dev->ptm_cap;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
-
-	if (!ptm)
+	if (!dev->ptm_cap)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_PTM);
-	if (!save_state)
-		return;
-
-	cap = (u32 *)&save_state->cap.data[0];
-	pci_read_config_dword(dev, ptm + PCI_PTM_CTRL, cap);
+	pci_saved_config_save_dword(dev, dev->ptm_cap + PCI_PTM_CTRL);
 }
 
 void pci_restore_ptm_state(struct pci_dev *dev)
 {
-	u16 ptm = dev->ptm_cap;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
-
-	if (!ptm)
-		return;
-
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_PTM);
-	if (!save_state)
+	if (!dev->ptm_cap)
 		return;
 
-	cap = (u32 *)&save_state->cap.data[0];
-	pci_write_config_dword(dev, ptm + PCI_PTM_CTRL, *cap);
+	pci_saved_config_restore_dword(dev, dev->ptm_cap + PCI_PTM_CTRL);
 }
 
 /* Enable PTM in the Control register if possible */
-- 
2.98.0.rc1.299.g237ac43ce3-goog

