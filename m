Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371666;
	b=cPKsfylFGrCLePFfVIzfZ8h62YEoQV47BVRdW+54H11E/GAZcZ9bEWvsSioRN+gBhrqC
	 mzaDp1yVZTZcZx2GWZ65+Hn6cagX4VKnoe9jGEUhtgVnWpgFYTSV10PePBNnHIBHdvygk
	 KE/NJ9ym5nMdo7DLsem4vjI8ebp1L5fO/15EBP4KyvKDmvxxOWjXngzw+Ztq6ht0lag+p
	 nqCC+2imW9tD6YZxQBWbbqAm1ES3aqq8dPewGt3mrMQsxDD4q7Hm2RmCcGd2tDMyr4cku
	 II9kbTumpn9HWHWBv+sui5gkDxYQqzP6MtmPQC0sKa9VHGLCXCtKGZr/llNFjM8GAbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Y0lc08/JHNPhTK+RcQ+puT+91T41Npxmc6M+vn0zNmg=;
	b=yfQc7YJ96YifPpWXFm7QV+kAt24nxg52EBsMQ8i1jyw5SZ+ai5qNe0j9n0e9ota6jDjt
	 EHBl2Edq4LZ7GQWWDmHCOuBy2jGLvdEJazCpQMbBkc7SnhBiaJYJTF2HsBBqFz5Y0lWoH
	 OZVOcQ0B+pkIQ1PVuYuJFCoMxafwcKPUaYBx9MqA1ObTZ5XY/SkomgHMTMZmMcxw5ibhu
	 K0I4MAxOAtKnvmxfAe2yCKrlY+bdH3qa3sLbVcEuSNyt59FffSND1zBJ+JdX8wjkvWRJW
	 o57LFk/gNlTKak+w3SBMnz7WVS2kP2vPNJaoKZLccE1Y81ufVQ7WKqBPj6mzXMtuYSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NKbJ9BC8;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0894060A5BD2
	for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 21:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0894060A5BD2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NKbJ9BC8
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8660622459cso1120785a34.1
        for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 13:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371664; x=1797976464; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0lc08/JHNPhTK+RcQ+puT+91T41Npxmc6M+vn0zNmg=;
        b=NKbJ9BC8OvFQouhkW7FOhTWORbxrtYz+A3tV1NzoJ3LN+NoSau9GgSC+GP9vBlAIJ0
         nsiPAAP7H3A9HMyknJpEN2fwvI38BGTFknJQLeDf/wEYukY02SGkIE32EpxWY3haJENH
         LFWRZ2SJdwTBvC8wBRudOBuX0pj6f44OdbxY9Ht1Cjg3l3gOtrZ0bFX8i4BLBi3TrWsM
         pJpOattWHbjtWAzHEKyJ6WIAq/3uwQcp4Oq2l9tXFh+R7UiAlNZUV70vPbRoVysyhpfr
         /bqiIkAMV3c+pnJ+AUQL8tls1/D95clOjbqVBXLTfI8vp8dkvp1t/jFneU4Y5jrUmINL
         236w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371664; x=1797976464;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0lc08/JHNPhTK+RcQ+puT+91T41Npxmc6M+vn0zNmg=;
        b=fOQ41TvedZRduaXM6n5tDMh9ghHzs+4X0pYdyI19GEm+ANMxJtmSegcACiu4a8YUNz
         NKBG04uyX67ACil9PS8/4Pf7vayZrAdw5ihzX1BPnOLNkPS865XhxwVlyyflrfXLLjf8
         RslTMcOlTl2t47TK31cUK0U2LqqxYwz+G2Ed1R08VoaWAHl+lsCBuSTLvx3QUvc0TiFd
         /Zr7xwG1OOWnIA91csmD1HKVRGDYCR8a3eWjDshzJZlq/qM7TO8zUGVw5evbQLw0EhrV
         IpA7k74uliZlMGbKelvWGvcvWEYEOGvCaePDSA59NlqW9YCAFedtjR9uRRJzmVs6sQz8
         mibg==
X-Forwarded-Encrypted: i=1; AL+hErHroGvV5R5FLonFjfnAjN6ALCtaLsi/V2AjiRFaF5TtznX9RRDmeuiPzzgyHvvr2dpCRv2TDIuPUhJo@lists.linux.dev
X-Gm-Message-State: AB4q+uHCrr5vS7pU6fagQhxuCvpbbdWzagdM/EpsNgjV3wjcnWA920Mk
	rbRr/5b5c5fXK3RCduJE8Dit7uwGh3c1Vmnd4+qn5NwOV+09M6QUMPA4OuUzM6NDe3EjIRpXars
	/zJKM0pRhjgOXCg==
X-Received: from jagi4-n1.prod.google.com ([2002:a05:6639:44:10b0:61a:c6d0:40f4])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a299:20b0:71a:fb0f:810c with SMTP id 006d021491bc7-71ff543cfa8mr53038eaf.63.1797371663799;
 Tue, 15 Dec 2026 13:54:23 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:59 +0000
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
Message-ID: <20261215215406.985352-14-dmatlack@google.com>
Subject: [PATCH v3 13/20] PCI/TPH: Save TPH state in the saved config store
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

Save and restore the TPH Control register and Steering Tag table through
the per-device saved config store instead of a private
pci_cap_saved_state buffer.

The Steering Tag table is variable length, so pci_tph_init() had to compute
a buffer size and both the save and restore loops had to walk that buffer
in step with configuration space. Reserve the table by offset instead so
that the loops can address the entries directly.

Reserve the registers in pci_reserve_tph_state(), called from
pci_tph_init(). pci_tph_init() ignored allocation failure of the old
buffer; a failure to allocate the store is now reported once during
device setup.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/tph.c | 47 ++++++++++++++++++-----------------------------
 1 file changed, 18 insertions(+), 29 deletions(-)

diff --git a/drivers/pci/tph.c b/drivers/pci/tph.c
index 4d064b86befc..12b513b3a353 100644
--- a/drivers/pci/tph.c
+++ b/drivers/pci/tph.c
@@ -441,10 +441,7 @@ EXPORT_SYMBOL(pcie_enable_tph);
 
 void pci_restore_tph_state(struct pci_dev *pdev)
 {
-	struct pci_cap_saved_state *save_state;
 	int num_entries, i, offset;
-	u16 *st_entry;
-	u32 *cap;
 
 	if (!pdev->tph_cap)
 		return;
@@ -452,29 +449,19 @@ void pci_restore_tph_state(struct pci_dev *pdev)
 	if (!pdev->tph_enabled)
 		return;
 
-	save_state = pci_find_saved_ext_cap(pdev, PCI_EXT_CAP_ID_TPH);
-	if (!save_state)
-		return;
-
 	/* Restore control register and all ST entries */
-	cap = &save_state->cap.data[0];
-	pci_write_config_dword(pdev, pdev->tph_cap + PCI_TPH_CTRL, *cap++);
-	st_entry = (u16 *)cap;
+	pci_saved_config_restore_dword(pdev, pdev->tph_cap + PCI_TPH_CTRL);
 	offset = PCI_TPH_BASE_SIZEOF;
 	num_entries = pcie_tph_get_st_table_size(pdev);
 	for (i = 0; i < num_entries; i++) {
-		pci_write_config_word(pdev, pdev->tph_cap + offset,
-				      *st_entry++);
+		pci_saved_config_restore_word(pdev, pdev->tph_cap + offset);
 		offset += sizeof(u16);
 	}
 }
 
 void pci_save_tph_state(struct pci_dev *pdev)
 {
-	struct pci_cap_saved_state *save_state;
 	int num_entries, i, offset;
-	u16 *st_entry;
-	u32 *cap;
 
 	if (!pdev->tph_cap)
 		return;
@@ -482,21 +469,14 @@ void pci_save_tph_state(struct pci_dev *pdev)
 	if (!pdev->tph_enabled)
 		return;
 
-	save_state = pci_find_saved_ext_cap(pdev, PCI_EXT_CAP_ID_TPH);
-	if (!save_state)
-		return;
-
 	/* Save control register */
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(pdev, pdev->tph_cap + PCI_TPH_CTRL, cap++);
+	pci_saved_config_save_dword(pdev, pdev->tph_cap + PCI_TPH_CTRL);
 
 	/* Save all ST entries in extended capability structure */
-	st_entry = (u16 *)cap;
 	offset = PCI_TPH_BASE_SIZEOF;
 	num_entries = pcie_tph_get_st_table_size(pdev);
 	for (i = 0; i < num_entries; i++) {
-		pci_read_config_word(pdev, pdev->tph_cap + offset,
-				     st_entry++);
+		pci_saved_config_save_word(pdev, pdev->tph_cap + offset);
 		offset += sizeof(u16);
 	}
 }
@@ -508,16 +488,25 @@ void pci_no_tph(void)
 	pr_info("PCIe TPH is disabled\n");
 }
 
-void pci_tph_init(struct pci_dev *pdev)
+static void pci_reserve_tph_state(struct pci_dev *pdev)
 {
 	int num_entries;
-	u32 save_size;
 
+	pci_saved_config_reserve(pdev, pdev->tph_cap + PCI_TPH_CTRL,
+				 sizeof(u32));
+
+	num_entries = pcie_tph_get_st_table_size(pdev);
+	if (num_entries)
+		pci_saved_config_reserve(pdev,
+					 pdev->tph_cap + PCI_TPH_BASE_SIZEOF,
+					 num_entries * sizeof(u16));
+}
+
+void pci_tph_init(struct pci_dev *pdev)
+{
 	pdev->tph_cap = pci_find_ext_capability(pdev, PCI_EXT_CAP_ID_TPH);
 	if (!pdev->tph_cap)
 		return;
 
-	num_entries = pcie_tph_get_st_table_size(pdev);
-	save_size = sizeof(u32) + num_entries * sizeof(u16);
-	pci_add_ext_cap_save_buffer(pdev, PCI_EXT_CAP_ID_TPH, save_size);
+	pci_reserve_tph_state(pdev);
 }
-- 
2.98.0.rc1.299.g237ac43ce3-goog

