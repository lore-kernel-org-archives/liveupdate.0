Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371657;
	b=ziPoEg3YwS+LD/2bcpNzvmXWMEgXAdGSGQC5swTHTQ3kro3p8jImLSKElKvwVv+fqrwE
	 0z0Aixfj6YmBU7vuJJGDqWXKrOA6AN4kkVJkhZahvvVVa2PoQLBQT2NWKByBAdsBCrVGn
	 pszyPTM0eJ404Ziynk6U2EDdnfDVq0RqgDcjHrLfUhsf2bvGLNlLD7d+0m8qAjUIH8heG
	 ypvWw95JeORzrHi2e1DRzIZWIbr2slwzKbtXnfhGXTQzzIyIHdTPwKgEfxlaJ/+ON9SH4
	 fRiByxyGMC5/mNl/08zfTRliUCe4UWsf9+Nzls3NEFlXUwlE7ofznlwnJmG5EMTLh0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+WA7Da8OGjZ8k06wFbLiOit9X7IuFtng2O8MWoG82pg=;
	b=iFrcONY9XD4BE+PXmyd5u474Mwn1e+YxeIOJ5x06XW8BYS0JQ5HyXX0vCkojUQ8ard+x
	 xMHUuRPN1rklqwEj4TMCB2rO1n+MjvJwA7Sr7C8d5ETgibtPq9zMfJYUN00f0wdp/uUa3
	 pgJDp5u6GmnkQ/D4KLJsk0VP9rLrIb9Wl6kbUukb4DbUSNrJ6+B98v9SH8SJGx69LryUy
	 MkHy2oQ33ZLnyNa0r8J/vp2Wft7zN6KSd1WNdZ8WiZxjjEIdnLbSPKPAj4FtSplNogJaV
	 nseVlrbcWcM9icgfoT/b8M5y20oLrKxafIHS0rjyJnnDy3sAtQ1NSNfokWdAs/jxKoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k7XRJKcw;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3927C60A260A
	for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 21:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3927C60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k7XRJKcw
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71dfd94c032so903957eaf.1
        for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 13:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371656; x=1797976456; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+WA7Da8OGjZ8k06wFbLiOit9X7IuFtng2O8MWoG82pg=;
        b=k7XRJKcwDc8fDIaPqJgMvYej8ZLND8/eKL2+YZZBVf6Fd11h5wS/1j81GW2KBV/7uQ
         CoY/XcNh7JOH9RpElCArW0hIRGr4YUT9S3f5l/Hybd8tr2l5LDR985pvBERofXGEqpmP
         FuJ2Wsab2PHTHu9hJwHWFFShVa5KKYsrm2Iai1KSlbmQxRw+aIVHtRV6kyrk8i7cTyCf
         YTb0xAtK9CtU5W7/J88etlPYyW/uVD/e+bJ8et3BdBxis1cmikothIRxaSo73pvh5jec
         tQEGl7tVXDx2utMtl6rtqYwIxC5zlJqLn+gv0fdXKGUe5wSAh3oedeCkedyjXNmk5TKh
         JaBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371656; x=1797976456;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+WA7Da8OGjZ8k06wFbLiOit9X7IuFtng2O8MWoG82pg=;
        b=nqLA9sgsHe5KHxre94L7mQcRy6HCw+JTmNWzVGL9ZoZNymZZE4z/1kzajPpPR6oAF9
         nJw1PcJbq1ucDEYDRiXXQQRezljv+xRYUZAmczO9yZkC2DxCo7oYRkC/9bkjbwXoiYQh
         CveY5rfaXzXAhSv8RuGb+1Ww7AR+Qae8tyNkaDtcIdfIYDRLJeupdOzYEGngmGwN3BsW
         WtvemFeVuDXgjoHYv+jFqhZcJxyOJ4cO0wCoAyHJEVAx1q6z7pFQ631ZCHFal2U+ghGL
         phVpUGEEFlk+GmUlJXzk2HfFmFpfZavRm8Jt78wZ8/Hi3dBddwDw23SMcrIaCEzCAbmH
         iGHA==
X-Forwarded-Encrypted: i=1; AL+hErHLn8z51WgOrwi3c3+jM+5gd7Hnd0eFkt1ZhRWsigADB29o3JwgUq9bjpxgb+MhsFxnaLG5RQ4ZMgel@lists.linux.dev
X-Gm-Message-State: AB4q+uEGzCtMG2nJaJB6gC1UtJiuvB+QKcYNm1MjssRl5JqcieA7JgT9
	0NApecz1LObp+bqIO7KcqjKbo5gyrYaWdktRoPqEA7NkzOEoxUkLCpdSa5RomuMnA6ti+1Uzaxb
	mOU/cE4VoG4lTJQ==
X-Received: from ilb12-n2.prod.google.com ([2002:a05:6e02:530c:20b0:520:6d86:da98])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1990:b0:71b:78f0:73b6 with SMTP id 006d021491bc7-71ff43dc8d4mr85166eaf.48.1797371655990;
 Tue, 15 Dec 2026 13:54:15 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:52 +0000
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
Message-ID: <20261215215406.985352-7-dmatlack@google.com>
Subject: [PATCH v3 06/20] PCI: Lay out struct pci_saved_state by configuration
 space offset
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

Store a device's saved state as a bitmap of the configuration space DWORDs
that were saved plus their values, instead of a copy of the configuration
space header followed by a list of pci_cap_saved_data records.

The old layout is defined by the kernel that saved the state, which ties
the blob to that kernel, so VFIO cannot carry a device's saved state
across a Live Update. In the new layout, a value's position follows from
the offset of its register in the device's configuration space.

The saved config store already describes the header and every reserved
register the same way, so pci_store_saved_state() copies whatever
pci_saved_config_reserved() reports as saved, and pci_load_saved_state()
writes each value back with pci_saved_config_set_dword(). In
pci_load_saved_state(), keep refusing state that the device has nowhere
to put, the equivalent of the old check that the capability existed and
its record was the expected size, since state saved from a different
device or kernel may name an offset that this device did not reserve.

No capability uses the store yet, and the patches that follow move them
into it one at a time, so keep appending the records of the capabilities
that still have their own buffer after the saved DWORDs. The blob
therefore continues to describe all of a device's saved state at every
step; a later patch drops the records once there are none left.

The bitmap adds 128 bytes to the blob. For example, once every
capability has moved into the store, the blob for an endpoint with PCIe,
AER, LTR and L1SS state grows from 146 to 236 bytes.

struct pci_saved_state is opaque to everything outside drivers/pci, so no
caller needs to change.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c | 76 ++++++++++++++++++++++++++++++++++++++++-------
 drivers/pci/pci.h |  3 ++
 2 files changed, 68 insertions(+), 11 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 2b685df92a89..83a0e412b173 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -2071,11 +2071,37 @@ void pci_restore_state(struct pci_dev *dev)
 }
 EXPORT_SYMBOL(pci_restore_state);
 
+/**
+ * struct pci_saved_state - a device's saved configuration space
+ * @dword_map: one bit per DWORD of configuration space, set if that DWORD
+ *	       was saved
+ * @dword_val: saved values, in ascending configuration space offset order
+ *
+ * Capabilities that have not moved to the saved config store yet keep their
+ * own buffer, and their records trail @dword_val until the last of those
+ * buffers goes away. Both areas vary in length and only one of them can be a
+ * flexible array member, so the records are reached with
+ * pci_saved_state_records() rather than declared here.
+ */
 struct pci_saved_state {
-	u32 config_space[16];
-	struct pci_cap_saved_data cap[];
+	unsigned long	dword_map[BITS_TO_LONGS(PCI_CFG_SPACE_EXP_DWORDS)];
+	u32		dword_val[];
+	/* struct pci_cap_saved_data cap[] follows dword_val */
 };
 
+/*
+ * The records that follow the saved DWORDs, one per capability that still has
+ * its own save buffer, terminated by an empty record.
+ */
+static struct pci_cap_saved_data *
+pci_saved_state_records(struct pci_saved_state *state)
+{
+	unsigned int nr_dwords = bitmap_weight(state->dword_map,
+					       PCI_CFG_SPACE_EXP_DWORDS);
+
+	return (struct pci_cap_saved_data *)&state->dword_val[nr_dwords];
+}
+
 /**
  * pci_store_saved_state - Allocate and return an opaque struct containing
  *			   the device saved state.
@@ -2085,16 +2111,27 @@ struct pci_saved_state {
  */
 struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 {
-	struct pci_saved_state *state;
+	DECLARE_BITMAP(map, PCI_CFG_SPACE_EXP_DWORDS);
 	struct pci_cap_saved_state *tmp;
 	struct pci_cap_saved_data *cap;
+	struct pci_saved_state *state;
+	unsigned int dword, i = 0;
 	size_t size;
 
 	if (!dev->state_saved)
 		return NULL;
 
-	size = sizeof(*state) + sizeof(struct pci_cap_saved_data);
+	bitmap_zero(map, PCI_CFG_SPACE_EXP_DWORDS);
+	for (dword = 0; dword < PCI_CFG_SPACE_EXP_DWORDS; dword++) {
+		if (pci_saved_config_reserved(dev, dword * sizeof(u32)))
+			__set_bit(dword, map);
+	}
 
+	size = struct_size(state, dword_val,
+			   bitmap_weight(map, PCI_CFG_SPACE_EXP_DWORDS));
+
+	/* Room for the buffers that are left, and for the terminator */
+	size += sizeof(struct pci_cap_saved_data);
 	hlist_for_each_entry(tmp, &dev->saved_cap_space, next)
 		size += sizeof(struct pci_cap_saved_data) + tmp->cap.size;
 
@@ -2102,16 +2139,22 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 	if (!state)
 		return NULL;
 
-	memcpy(state->config_space, dev->saved_config.header,
-	       sizeof(state->config_space));
+	bitmap_copy(state->dword_map, map, PCI_CFG_SPACE_EXP_DWORDS);
+
+	for_each_set_bit(dword, map, PCI_CFG_SPACE_EXP_DWORDS) {
+		unsigned int off = dword * sizeof(u32);
+
+		state->dword_val[i++] = pci_saved_config_get_dword(dev, off);
+	}
 
-	cap = state->cap;
+	cap = pci_saved_state_records(state);
 	hlist_for_each_entry(tmp, &dev->saved_cap_space, next) {
 		size_t len = sizeof(struct pci_cap_saved_data) + tmp->cap.size;
+
 		memcpy(cap, &tmp->cap, len);
 		cap = (struct pci_cap_saved_data *)((u8 *)cap + len);
 	}
-	/* Empty cap_save terminates list */
+	/* Empty record terminates the list */
 
 	return state;
 }
@@ -2126,16 +2169,27 @@ int pci_load_saved_state(struct pci_dev *dev,
 			 struct pci_saved_state *state)
 {
 	struct pci_cap_saved_data *cap;
+	unsigned int dword, i = 0;
 
 	dev->state_saved = false;
 
 	if (!state)
 		return 0;
 
-	memcpy(dev->saved_config.header, state->config_space,
-	       sizeof(state->config_space));
+	for_each_set_bit(dword, state->dword_map, PCI_CFG_SPACE_EXP_DWORDS) {
+		unsigned int off = dword * sizeof(u32);
+
+		/*
+		 * Refuse state that the device has nowhere to put, e.g.
+		 * because it was saved from a different device.
+		 */
+		if (!pci_saved_config_reserved(dev, off))
+			return -EINVAL;
+
+		pci_saved_config_set_dword(dev, off, state->dword_val[i++]);
+	}
 
-	cap = state->cap;
+	cap = pci_saved_state_records(state);
 	while (cap->size) {
 		struct pci_cap_saved_state *tmp;
 
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index b59464296827..000ac60b8dfe 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -270,6 +270,9 @@ struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
 /* DWORDs of the configuration space header, i.e. pci_saved_config.header[] */
 #define PCI_STD_HEADER_DWORDS	(PCI_STD_HEADER_SIZEOF / sizeof(u32))
 
+/* DWORDs of the largest configuration space a device can have */
+#define PCI_CFG_SPACE_EXP_DWORDS	(PCI_CFG_SPACE_EXP_SIZE / sizeof(u32))
+
 void pci_saved_config_init(struct pci_dev *dev);
 void pci_saved_config_finalize(struct pci_dev *dev);
 void pci_saved_config_release(struct pci_dev *dev);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

