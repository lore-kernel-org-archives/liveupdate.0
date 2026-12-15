Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371653;
	b=cPQ2IArhoL13nwc++pgruab5t+OktCvbjfcCcaeH5EU8GhKNS0IxMuHrdfJpkv8yHWJW
	 wpEqwpGw/7XLvKhg0cZ3gQvL3ThhrNkZFeNYtYHEq0i//7bjEfohmq+11W3he7k5QuQRk
	 dBC8IjvLzd+F+lUWc7licWGHDEcSgzMnFXCXff2Q1E1MODh8YDUrCrWXAlcnBQqFP1Sue
	 hli2rNyLfaPnscIURlo4jsCUPGIoOGo/dwbs8ho7K70jVS9hbGPAcskpprng9ZtbE226n
	 PL6ffStrxy6fx8o+AaE/TJjI3ZxBqbkbzPJK0ILqAIyYfyjdTq0z6Q3gPf34H/Bqw6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=zbMW+n5kyV12zr4TtTy7hxMLixvPStLS4MYB5Q1mJpY=;
	b=vXCwkMtesNBHFxf7ROVOLFJw21/mLJkc2L7ntcrH0ZngnAmrrW9YUofJTiXymmPv2w/p
	 Wzz2ogisVzdQLLdkL3pYs+l/PThKmHurTerel+IEDA+N43O5OTyCazH/rmpV/RF8f5/iD
	 RGmwQhDLqCsmj+fUz78zIVmPjOyTHkmbuvR8fRAMtW3PsOa6+QJJtC3hV+TF6t4oxvSnX
	 OValCujlZDcCpqnzcMqEqMV5U9e+xvfKR8o9XRsuaotW9+e/pIKWYWTGLi+JaTsNqBUrS
	 u463nyD4lRHiiyvKIP6QRpZXCdsCmXd6BJY+IjG2oJHS3qOW0jSX0EGcTY2XWTRRB2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g+A6Ih7e;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85CD606A336
	for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 21:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A85CD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g+A6Ih7e
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-6f4d828b9eeso1002692eaf.1
        for <liveupdate@lists.linux.dev>; Tue, 15 Dec 2026 13:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371652; x=1797976452; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zbMW+n5kyV12zr4TtTy7hxMLixvPStLS4MYB5Q1mJpY=;
        b=g+A6Ih7ex2PgoymkrZfN2RSZqP0enVTuGxtuCIPZbXUpr7eoBAEhqwSq/1O1ewzkne
         xz8nQ6D2OztMSyx6o25lQ+ig6joro32ayhC0QLGsz9EsfwatiA7mPVGYJhEdTS+ZGSzf
         VkFJVsd8MVSVcZtxBDZhyaLHEiRRt2eFy9De9xtteo1y/Z2p7ML8hB93qG/hAUxIjtjF
         QizS3/2/3btOJWQk7jIGOUf/GnmaHt3jUa2U5BKGHAXG33ocmFQpPvuWYEfpS+EQJlBi
         Dyx7vZfqZ382tTp/3df57s8ooSRtYEp7u5EvRKl2eJfdlJ/uymy3PDNOdmuDTFp92mez
         apxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371652; x=1797976452;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zbMW+n5kyV12zr4TtTy7hxMLixvPStLS4MYB5Q1mJpY=;
        b=ErC8XYaPbNWW+9bz8RgWlWcfTvE8hLKLiPr+6HqG0g2I/CPBlyFu1rnm4IKvUZSdqB
         xApQ8kRETrOQVLyYuEK5r793JE06/64e9htcF3sJ6JiD/yjxq3bKTQoTopyq7rLirbXv
         GuakOHAKrIbdGc9OK4COa3pwAsFQoToqYbB6sYCkyrVjvh9Oqq8L579QrAfEo7PnQlkS
         ixL/FN+FmicmAd5QGgJ7a0N/0elty/CIl/gF0abTfwVrcMdgfu1eAyGBoHJrcBgA40jj
         jl3OyBtk4yLOmv5wATpA7lylJc8JnbW7XIEmPJnwc+JkFF5O7sLDKPbcT4h4lSIdXZwQ
         eq8Q==
X-Forwarded-Encrypted: i=1; AL+hErHe3M4mF89GuOSa7NB8KHVaQMzIooos9xQEYMQqoMg31y68AMi2SZ6Y6+7QFr5TZZnTjQeCOew7hRKc@lists.linux.dev
X-Gm-Message-State: AB4q+uG/Pjb0azOZBMEIvelV1a5kaAzx64LyT7oXhpMzMRkT8b2ZMf6/
	K5QcYKNIyOZ6dfrCUZq6PHn6GfanwPT+36rorn5hwtwG4K5bgOdRl9PJxaio1BMxiHf/YOILnbi
	p++nQsqejDb/Uqg==
X-Received: from ilnv4.prod.google.com ([2002:a92:c804:0:b0:53c:f2dd:1e17])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:83d8:20b0:71b:bfdb:69c5 with SMTP id 006d021491bc7-71f69c4bae6mr363579eaf.53.1797371651528;
 Tue, 15 Dec 2026 13:54:11 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:48 +0000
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
Message-ID: <20261215215406.985352-3-dmatlack@google.com>
Subject: [PATCH v3 02/20] PCI: Add accessors for the saved configuration space header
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

Add pci_saved_config_get_dword() and pci_saved_config_set_dword() to read
and change the configuration space header that pci_save_state() saved,
and use pci_saved_config_set_dword() in pci_std_update_resource() instead
of writing pci_dev.saved_config_space[] directly.

The PCI core is about to change how it stores a device's saved
configuration space, so code outside the PCI core must stop accessing
saved_config_space[] directly. Export pci_saved_config_get_dword() for
amdgpu, which writes the saved header back by hand after a reset.
pci_saved_config_set_dword() is only needed inside the PCI core.

For now, both accept only DWORD-aligned offsets within the header and
are backed by saved_config_space[].

No functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/Makefile       |  3 +-
 drivers/pci/pci.h          |  2 ++
 drivers/pci/saved-config.c | 56 ++++++++++++++++++++++++++++++++++++++
 drivers/pci/setup-res.c    |  4 +--
 include/linux/pci.h        |  1 +
 5 files changed, 63 insertions(+), 3 deletions(-)
 create mode 100644 drivers/pci/saved-config.c

diff --git a/drivers/pci/Makefile b/drivers/pci/Makefile
index e8d003cb6757..55a32db2566f 100644
--- a/drivers/pci/Makefile
+++ b/drivers/pci/Makefile
@@ -5,7 +5,8 @@
 obj-$(CONFIG_PCI)		+= access.o bus.o probe.o host-bridge.o \
 				   remove.o pci.o pci-driver.o search.o \
 				   rebar.o rom.o setup-res.o irq.o vpd.o \
-				   setup-bus.o vc.o mmap.o devres.o
+				   setup-bus.o vc.o mmap.o devres.o \
+				   saved-config.o
 
 obj-$(CONFIG_PCI)		+= msi/
 obj-$(CONFIG_PCI)		+= pcie/
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 8fc4b18738bf..f703a00a3e41 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -267,6 +267,8 @@ struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap);
 struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
 						   u16 cap);
 
+void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val);
+
 #define PCI_PM_D2_DELAY         200	/* usec; see PCIe r4.0, sec 5.9.1 */
 #define PCI_PM_D3HOT_WAIT       10	/* msec */
 #define PCI_PM_D3COLD_WAIT      100	/* msec */
diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
new file mode 100644
index 000000000000..8c0addc496c4
--- /dev/null
+++ b/drivers/pci/saved-config.c
@@ -0,0 +1,56 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Saved configuration space.
+ *
+ * pci_save_state() saves a device's configuration space header, and
+ * pci_restore_state() writes it back. Code that needs to read or change the
+ * saved values in between uses the accessors below, so that it does not
+ * depend on how the PCI core stores them.
+ */
+
+#include <linux/pci.h>
+
+#include "pci.h"
+
+static bool pci_saved_config_valid_off(unsigned int off)
+{
+	return !WARN_ON_ONCE(off >= PCI_STD_HEADER_SIZEOF ||
+			     !IS_ALIGNED(off, sizeof(u32)));
+}
+
+/**
+ * pci_saved_config_get_dword - get the saved value of a 32-bit register
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ *
+ * Only the configuration space header can be read with this, i.e. @off must
+ * be a DWORD-aligned offset below PCI_STD_HEADER_SIZEOF.
+ *
+ * Return: the value of the register saved by pci_save_state(), or 0 if @off
+ * is not valid.
+ */
+u32 pci_saved_config_get_dword(struct pci_dev *dev, unsigned int off)
+{
+	if (!pci_saved_config_valid_off(off))
+		return 0;
+
+	return dev->saved_config_space[off / sizeof(u32)];
+}
+EXPORT_SYMBOL_GPL(pci_saved_config_get_dword);
+
+/**
+ * pci_saved_config_set_dword - change the saved value of a 32-bit register
+ * @dev: the PCI device
+ * @off: offset of the register in configuration space
+ * @val: value to save
+ *
+ * Only the configuration space header can be changed with this, i.e. @off
+ * must be a DWORD-aligned offset below PCI_STD_HEADER_SIZEOF.
+ */
+void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val)
+{
+	if (!pci_saved_config_valid_off(off))
+		return;
+
+	dev->saved_config_space[off / sizeof(u32)] = val;
+}
diff --git a/drivers/pci/setup-res.c b/drivers/pci/setup-res.c
index 376f09630a4a..539d276c1248 100644
--- a/drivers/pci/setup-res.c
+++ b/drivers/pci/setup-res.c
@@ -102,7 +102,7 @@ static void pci_std_update_resource(struct pci_dev *dev, int resno)
 	}
 
 	pci_write_config_dword(dev, reg, new);
-	dev->saved_config_space[reg / 4] = new;
+	pci_saved_config_set_dword(dev, reg, new);
 	pci_read_config_dword(dev, reg, &check);
 
 	if ((new ^ check) & mask) {
@@ -113,7 +113,7 @@ static void pci_std_update_resource(struct pci_dev *dev, int resno)
 	if (res->flags & IORESOURCE_MEM_64) {
 		new = region.start >> 16 >> 16;
 		pci_write_config_dword(dev, reg + 4, new);
-		dev->saved_config_space[(reg + 4) / 4] = new;
+		pci_saved_config_set_dword(dev, reg + 4, new);
 		pci_read_config_dword(dev, reg + 4, &check);
 		if (check != new) {
 			pci_err(dev, "%s: error updating (high %#010x != %#010x)\n",
diff --git a/include/linux/pci.h b/include/linux/pci.h
index c77bfcc1d759..a8075a246b18 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1541,6 +1541,7 @@ int pci_load_saved_state(struct pci_dev *dev,
 			 struct pci_saved_state *state);
 int pci_load_and_free_saved_state(struct pci_dev *dev,
 				  struct pci_saved_state **state);
+u32 pci_saved_config_get_dword(struct pci_dev *dev, unsigned int off);
 int pci_platform_power_transition(struct pci_dev *dev, pci_power_t state);
 int pci_set_power_state(struct pci_dev *dev, pci_power_t state);
 int pci_set_power_state_locked(struct pci_dev *dev, pci_power_t state);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

