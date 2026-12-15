Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371662;
	b=h2+gi8aDVJfCG+zDjC4DFFYpZp7v3lhsz6nuWsO8/lUPeRJgm+SPz5v+ORWFIiEhEC5/
	 xBXaQ7Za16z8dmVKyKFtgEe/5mvOqFEsF5mgCUuHGM05HF8j/tKmw4VLz9V5XnOega2R0
	 UrJALewM23LCJ0iP3Qd4mIlKx8fFjh4oqxeUolmvmEHdR9wTzytmuQ/KFQuX/MVTjQ0+d
	 C820buV5BSWApFfOxN+lcXhbE1PBXx90UCJ9RJpgmt702Og4NrZkIfTYkfY/7erWcQZuG
	 JpI5gqcQ+oXxcNY6whfeTPEmS1va2KHG8e/5fixSH7Hl+yBXS6TLTk7XaeCenDmAuQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jasII1J0TS3jtG5Cr/pvSmJWGn5adGlVLRbrrWpKrhk=;
	b=f2XHkRNjo+4esdE4hn4+ksDLr+wI5gWVItTVFkVuI+9tvhJQ5ucRqLDxh3ZVR/wEaa6H
	 3ks6dl96N2hhzFFvMPhLSDliVWn9LKGeDgxE3jNuHXrsaWc3vQd2h2lCgZXzYS2e3/FKO
	 z8NoCG36CAhFuOpjM3hBz35DDLU6V+hZ4naG2PjYiYnzaaS4aZduar3e2K3LbYa+TjBZD
	 kLWRb9ByD68CbR06nOKzEmnqqeIJ7/j0lFIJfGxFZAsfk0/iZhx7TzS8J/MXPgM1PYa9f
	 0RjtecP9t949ZER0OHMm2s57QEGpp3qhxmfNF/IVu/19WJMqg29HorRxMYqA9noUE9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NXKMc649;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25F2606A6B6
	for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 21:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D25F2606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NXKMc649
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71c22aea877so1646584eaf.0
        for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 13:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371661; x=1797976461; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jasII1J0TS3jtG5Cr/pvSmJWGn5adGlVLRbrrWpKrhk=;
        b=NXKMc649Asc6kJLARZQD0AGD5eZ/R1gFDKwdEv1MpCRhe++LrzQ7x02f4WxxIASi1q
         5MtkXD/uu39r5aCNzqdrGCUSDrQJo0jhBDZ/Tnw52yYGxta54tWvxrGtv4h3GOq3HmH4
         rGpEesn6EW8QWiKIytPpPg+UzWaVfHf29t9fC2+G57zq5maAm5rg26E3ZaUAt7jZg5yR
         k0n+O7ykhL+snZj0MwjLpuF690VWM3OldTIKdR6fLO1XphjKOAStqffpeyr1V7PWZ/Xj
         s61MvhTggg1qwtF0x7JANq+YRy4w2fAb1haYexqr5/wFsZLsE2SBVsFPo+fAmZGbOOEF
         YUkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371661; x=1797976461;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jasII1J0TS3jtG5Cr/pvSmJWGn5adGlVLRbrrWpKrhk=;
        b=0lKduygUU58qZqEmF/K6Nw0mHV3Dh+rQTooXXH1GhPoIDrg8X0P6zTrZ8e82sC0156
         ngjBUmBVGlTz1GnJZk28hZ8nGgRM/r/rZumIqZlGb3Da12EI6hWgJQXJ+jcDgUZM9sUH
         ryvx+7IPRjlMqSrHzhGHNAGE6FP8ZY7NtygfjQ0e3+nxr10sEHMWRqycyccKj6VNgqko
         HRIrzFWv3aDZTxi8VBLoF1OjXuNNKrenCUXttj7JY0HvpDvrwvi2FljY9AHtupdaZnqT
         1xDb7EIiLeYeY/SKnLCww/9KpiFF4HkV1o+twgcvnocmSNX58pWAjuGPFtwSTgr6jZZB
         cIuA==
X-Forwarded-Encrypted: i=1; AL+hErEnvtuUII18UpHVdB4jFt8ItSgo04QJRDe5cLallsb0475Ip3pBj0O9fNy9ZtweSxHzOd6GNCI8Vq/T@lists.linux.dev
X-Gm-Message-State: AB4q+uFOfRIcgK/o0bh2FrjbJWROlbn0jQEjQiW8jPy7+4MpDF7UQAhR
	xK5McbXhIX3oV4kYX8vrruEEbFvdoaFOtqoMvoFL2Dvt3tL6zcdRpdnIKUfSioom4yF1pwcvhrL
	b+EQKdikyubsuWw==
X-Received: from jabci14.prod.google.com ([2002:a05:6638:3d8e:b0:61c:f132:938b])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4dc6:b0:71b:7b35:562e with SMTP id 006d021491bc7-71fe3d50fc9mr105678eaf.8.1797371660507;
 Tue, 15 Dec 2026 13:54:20 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:56 +0000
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
Message-ID: <20261215215406.985352-11-dmatlack@google.com>
Subject: [PATCH v3 10/20] PCI/ASPM: Save L1SS state in the saved config store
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

Save and restore the L1 PM Substates control registers through the
per-device saved config store instead of a private pci_cap_saved_state
buffer.

pci_restore_aspm_l1ss_state() needs both the Upstream and Downstream
Port's saved L1SS configuration, and had to fetch two buffers and decode
each by index. Read the saved values by configuration space offset
instead, which names the register at every use. Skip the restore unless
both devices' L1SS registers are reserved, as it was skipped before if
either buffer was missing.

Reserve PCI_L1SS_CTL1 and PCI_L1SS_CTL2 with a single request in
pci_reserve_aspm_l1ss_state(), since they are adjacent DWORDs. Skip the
reservation when the device has no L1SS capability, which
pci_add_ext_cap_save_buffer() did implicitly.

pci_configure_aspm_l1ss() allocated the buffer, but it runs from
pci_configure_device(), before pci_init_capabilities() initializes the
saved config store. Keep finding the capability there, and reserve the
registers from pci_allocate_cap_save_buffers() with the other
capabilities.

No functional change intended, other than dropping the per-capability
error message.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c       |  1 +
 drivers/pci/pci.h       |  1 +
 drivers/pci/pcie/aspm.c | 61 ++++++++++++++++++-----------------------
 3 files changed, 29 insertions(+), 34 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 555f6fb9ffb2..718a971dbfb3 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -3782,6 +3782,7 @@ void pci_allocate_cap_save_buffers(struct pci_dev *dev)
 	pci_reserve_pcie_state(dev);
 	pci_reserve_pcix_state(dev);
 	pci_reserve_ltr_state(dev);
+	pci_reserve_aspm_l1ss_state(dev);
 
 	pci_allocate_acs_save_buffer(dev);
 	pci_allocate_vc_save_buffers(dev);
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index df3ff5ea6e7d..579f32a86e98 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -1166,6 +1166,7 @@ void pci_save_ltr_state(struct pci_dev *dev);
 void pci_reserve_ltr_state(struct pci_dev *dev);
 void pci_restore_ltr_state(struct pci_dev *dev);
 void pci_configure_aspm_l1ss(struct pci_dev *dev);
+void pci_reserve_aspm_l1ss_state(struct pci_dev *dev);
 void pci_save_aspm_l1ss_state(struct pci_dev *dev);
 void pci_restore_aspm_l1ss_state(struct pci_dev *dev);
 
diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index 02185642b1fc..db59a537eb8b 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -67,22 +67,26 @@ void pci_restore_ltr_state(struct pci_dev *dev)
 
 void pci_configure_aspm_l1ss(struct pci_dev *pdev)
 {
-	int rc;
-
 	pdev->l1ss = pci_find_ext_capability(pdev, PCI_EXT_CAP_ID_L1SS);
+}
 
-	rc = pci_add_ext_cap_save_buffer(pdev, PCI_EXT_CAP_ID_L1SS,
-					 2 * sizeof(u32));
-	if (rc)
-		pci_err(pdev, "unable to allocate ASPM L1SS save buffer (%pe)\n",
-			ERR_PTR(rc));
+/*
+ * Called from pci_init_capabilities(), not pci_configure_aspm_l1ss(), which
+ * runs before the saved config store is initialized.
+ */
+void pci_reserve_aspm_l1ss_state(struct pci_dev *pdev)
+{
+	if (!pdev->l1ss)
+		return;
+
+	/* PCI_L1SS_CTL1 and PCI_L1SS_CTL2 are adjacent DWORDs */
+	pci_saved_config_reserve(pdev, pdev->l1ss + PCI_L1SS_CTL1,
+				 2 * sizeof(u32));
 }
 
 void pci_save_aspm_l1ss_state(struct pci_dev *pdev)
 {
 	struct pci_dev *parent = pdev->bus->self;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
 
 	/*
 	 * If this is a Downstream Port, we never restore the L1SS state
@@ -99,32 +103,21 @@ void pci_save_aspm_l1ss_state(struct pci_dev *pdev)
 	 * Save L1 substate configuration. The ASPM L0s/L1 configuration
 	 * in PCI_EXP_LNKCTL_ASPMC is saved by pci_save_pcie_state().
 	 */
-	save_state = pci_find_saved_ext_cap(pdev, PCI_EXT_CAP_ID_L1SS);
-	if (!save_state)
-		return;
-
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(pdev, pdev->l1ss + PCI_L1SS_CTL2, cap++);
-	pci_read_config_dword(pdev, pdev->l1ss + PCI_L1SS_CTL1, cap++);
+	pci_saved_config_save_dword(pdev, pdev->l1ss + PCI_L1SS_CTL2);
+	pci_saved_config_save_dword(pdev, pdev->l1ss + PCI_L1SS_CTL1);
 
 	/*
 	 * Save parent's L1 substate configuration so we have it for
 	 * pci_restore_aspm_l1ss_state(pdev) to restore.
 	 */
-	save_state = pci_find_saved_ext_cap(parent, PCI_EXT_CAP_ID_L1SS);
-	if (!save_state)
-		return;
-
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(parent, parent->l1ss + PCI_L1SS_CTL2, cap++);
-	pci_read_config_dword(parent, parent->l1ss + PCI_L1SS_CTL1, cap++);
+	pci_saved_config_save_dword(parent, parent->l1ss + PCI_L1SS_CTL2);
+	pci_saved_config_save_dword(parent, parent->l1ss + PCI_L1SS_CTL1);
 }
 
 void pci_restore_aspm_l1ss_state(struct pci_dev *pdev)
 {
-	struct pci_cap_saved_state *pl_save_state, *cl_save_state;
 	struct pci_dev *parent = pdev->bus->self;
-	u32 *cap, pl_ctl1, pl_ctl2, pl_l1_2_enable;
+	u32 pl_ctl1, pl_ctl2, pl_l1_2_enable;
 	u32 cl_ctl1, cl_ctl2, cl_l1_2_enable;
 	u16 clnkctl, plnkctl;
 
@@ -139,17 +132,17 @@ void pci_restore_aspm_l1ss_state(struct pci_dev *pdev)
 	if (!pdev->l1ss || !parent->l1ss)
 		return;
 
-	cl_save_state = pci_find_saved_ext_cap(pdev, PCI_EXT_CAP_ID_L1SS);
-	pl_save_state = pci_find_saved_ext_cap(parent, PCI_EXT_CAP_ID_L1SS);
-	if (!cl_save_state || !pl_save_state)
+	/* CTL1 and CTL2 are reserved together */
+	if (!pci_saved_config_reserved(pdev, pdev->l1ss + PCI_L1SS_CTL1) ||
+	    !pci_saved_config_reserved(parent, parent->l1ss + PCI_L1SS_CTL1))
 		return;
 
-	cap = &cl_save_state->cap.data[0];
-	cl_ctl2 = *cap++;
-	cl_ctl1 = *cap;
-	cap = &pl_save_state->cap.data[0];
-	pl_ctl2 = *cap++;
-	pl_ctl1 = *cap;
+	cl_ctl1 = pci_saved_config_get_dword(pdev, pdev->l1ss + PCI_L1SS_CTL1);
+	cl_ctl2 = pci_saved_config_get_dword(pdev, pdev->l1ss + PCI_L1SS_CTL2);
+	pl_ctl1 = pci_saved_config_get_dword(parent,
+					     parent->l1ss + PCI_L1SS_CTL1);
+	pl_ctl2 = pci_saved_config_get_dword(parent,
+					     parent->l1ss + PCI_L1SS_CTL2);
 
 	/* Make sure L0s/L1 are disabled before updating L1SS config */
 	pcie_capability_read_word(pdev, PCI_EXP_LNKCTL, &clnkctl);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

